# Aeri Lowell

A community fork of Aeri 0.5.1 for Windows. This portable edition starts with the Lowell Green theme.

Extract the ZIP to a writable folder and run `ytm-rs.exe`. Settings and caches live in the `data` folder alongside the app. Automatic installation of upstream updates is initially disabled.

The release includes the original Aeri license. The source for each build is available from its release tag.

## Build

From the root of the matching release tag, with Rust stable and the Windows MSVC build tools installed:

```powershell
cargo build --release --locked --config profile.release.lto=false --config profile.release.codegen-units=32 --config profile.release.opt-level=2
```

For the portable package, put `target/release/ytm-rs.exe`, `installer/portable.txt`, `LICENSE`, this README, and the `data` folder next to one another.

This community build does not include credentials for Aeri's hosted lyrics proxy or Last.fm integration.

## Windows installer

After building the Windows x64 executable, compile `installer/lowell.iss` with Inno Setup 6. The installer uses the same theme and initial settings as the portable ZIP. It installs per user and keeps its data under the chosen install directory.
