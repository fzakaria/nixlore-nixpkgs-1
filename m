From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: 0.3.7 -> 0.3.8
Date: Fri, 12 Jul 2024 08:12:19 +0000
Message-ID: <326337.c2225057551@nixpkgs.nixlore.dev>
In-Reply-To: <326337@nixpkgs.nixlore.dev>
References: <326337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326337#issuecomment-2225057551
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `open-webui` shouldn't be broken any more, I can build it with ofborg

I am getting this:

```
nix build https://github.com/NixOS/nixpkgs/archive/refs/heads/open-webui/bump/0-3-8.zip#open-webui
error: Package ‘python3.12-wasmer-1.2.0’ in /nix/store/7iqf3axmyzw262hx7y9awfmf6015j2jb-source/pkgs/development/python-modules/wasmer/default.nix:78 is marked as broken, refusing to evaluate.
```
