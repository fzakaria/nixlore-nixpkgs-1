From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: add lib to repl to make debugging even easier
Date: Thu, 18 Jan 2024 14:40:47 +0000
Message-ID: <279170.c1898608578@nixpkgs.nixlore.dev>
In-Reply-To: <279170@nixpkgs.nixlore.dev>
References: <279170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279170#issuecomment-1898608578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vm tests seem to fail :/

```
error processing entry /build/root/nix/store/sz011gslhakpyd8jykijq15hqyrwfav7-rustc-1.75.0-doc, aborting
error processing entry /build/root/nix/store, aborting
error processing entry /build/root/nix, aborting
[   78.089026] reboot: Restarting system
ERROR: cptofs failed. diskSize might be too small for closure.
error: builder for '/nix/store/wl87n285zf8mn7d00v2pg49xhczvvvjz-nixos-disk-image.drv' failed with exit code 1;
```
