From: "arichtman-srt" <arichtman-srt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.mitmproxy-macos
Date: Mon, 15 Apr 2024 06:29:57 +0000
Message-ID: <291753.c2055577877@nixpkgs.nixlore.dev>
In-Reply-To: <291753@nixpkgs.nixlore.dev>
References: <291753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291753#issuecomment-2055577877
X-GitHub-Login: arichtman-srt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ditto aarch64-darwin

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(arichtman): `"darwin"`
 - nixpkgs: `/Users/arichtman/.nix-defexpr/channels/nixpkgs`
```
