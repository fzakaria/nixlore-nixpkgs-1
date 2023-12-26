From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.3.4 -> 2.4.0
Date: Tue, 26 Dec 2023 03:32:52 +0000
Message-ID: <275938.c1869227060@nixpkgs.nixlore.dev>
In-Reply-To: <275938@nixpkgs.nixlore.dev>
References: <275938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275938#issuecomment-1869227060
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Guanran928 this should resolve the build for you, if you want to try this PR.

Works for me :-)
~~not sure why its still not detecting my macOS version correctly lol~~

```
~ took 2m16s > nix build github:khaneliman/nixpkgs/fastfetch#fastfetch && ./result/bin/fastfetch --version
fastfetch 2.4.0 (x86_64)
```
