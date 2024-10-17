From: "Byteingpython" <Byteingpython@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Decent Sampler VST Error
Date: Thu, 17 Oct 2024 10:43:12 +0000
Message-ID: <349256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349256
X-GitHub-Login: Byteingpython
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Decent Sampler VST-Plugin cannot be loaded by my DAW (Bitwig Studio). Bitwig gibes me the following Error Messages

> com.bitwig.flt.library.metadata.reader.exception.CouldNotReadMetadataException: could not read metadata: Failed to load VST 2 plug-in /run/current-system/sw/lib/vst/DecentSampler.so: libnghttp2.so.14: cannot open shared object file: No such file or directory

> com.bitwig.flt.library.metadata.reader.exception.CouldNotReadMetadataException: could not read metadata: Failed to load VST 3 plug-in /run/current-system/sw/lib/vst3/DecentSampler.vst3: libnghttp2.so.14: cannot open shared object file: No such file or directory


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Bitwig Studio and Decent Sampler
2. In Bitwig go to Settings -> Plug-ins and click on "Show plug-in errors" at the bottom

### Notify maintainers

@adam248 

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349256
