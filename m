From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youtube-tui: dyld: Library not loaded (libsixel.1.dylib)
Date: Thu, 19 Oct 2023 21:02:53 +0000
Message-ID: <262140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262140
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Try to run `youtube-tui` on darwin

It fails:
```
nix-shell -p youtube-tui
[nix-shell:~$ youtube-tui
dyld: Library not loaded: /private/tmp/nix-build-youtube-tui-0.8.0.drv-0/source/target/x86_64-apple-darwin/release/build/sixel-sys-b00950e95dc7149f/out/lib/libsixel.1.dylib
  Referenced from: /nix/store/ai1p7f9qv7b4hwfr3lr1dp5dpiz86pb4-youtube-tui-0.8.0/bin/youtube-tui
  Reason: image not found
Abort trap: 6
```

### Expected behavior
`youtube-tui` runs with no issue

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@Ruixi-rebirth 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262140
