From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wezterm
Date: Wed, 14 Aug 2024 16:11:38 +0000
Message-ID: <334650.c2289216945@nixpkgs.nixlore.dev>
In-Reply-To: <334650@nixpkgs.nixlore.dev>
References: <334650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334650#issuecomment-2289216945
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build error came with https://github.com/NixOS/nixpkgs/pull/332764

```console
root in /etc/nixos 
❯ nix build github:nixos/nixpkgs/2ed49f0b547406c3b9b7b3c865e08fdecf3bdbae#wezterm --rebuild

root in /etc/nixos took 3m48s 
❯ nix build github:nixos/nixpkgs/57d0d4a8f3025e2b902d2b4403bcece26ad1ea74#wezterm --rebuild

root in /etc/nixos took 3m24s 
❯ nix build github:nixos/nixpkgs/9ccfa877218074582ff21fe950944fa0a7240248#wezterm --rebuild
error: some outputs of '/nix/store/l4ha5w08li3dj3s5jf0qr9rl7pd1f3pn-wezterm-20240203-110809-5046fc22.drv' are not valid, so checking is not possible

root in /etc/nixos took 14s 
❯ nix run github:nixos/nixpkgs/9ccfa877218074582ff21fe950944fa0a7240248#wezterm
error: builder for '/nix/store/l4ha5w08li3dj3s5jf0qr9rl7pd1f3pn-wezterm-20240203-110809-5046fc22.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling safemem v0.3.3
       >    Compiling line-wrap v0.1.1
       >    Compiling cairo-sys-rs v0.18.0 (/build/source/deps/cairo)
       >    Compiling quick-xml v0.30.0
       >    Compiling serde_derive v1.0.196
       >    Compiling thiserror-impl v1.0.56
       >    Compiling tracing-attributes v0.1.27
       > For more information about this error, try `rustc --explain E0282`.
       > error: could not compile `time` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/l4ha5w08li3dj3s5jf0qr9rl7pd1f3pn-wezterm-20240203-110809-5046fc22.drv'.
```
