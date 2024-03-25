From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.jaxlibWithCuda`
Date: Mon, 25 Mar 2024 21:24:30 +0000
Message-ID: <296737.c2018944451@nixpkgs.nixlore.dev>
In-Reply-To: <296737@nixpkgs.nixlore.dev>
References: <296737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2018944451
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a local clone of nixpkgs at `~/projects/nixpkgs`, and I ran the command
```shell
NIXPKGS_ALLOW_UNFREE=1 nix build --print-build-logs --file ~/projects/nixpkgs python3Packages.jaxlibWithCuda
```
Does it depend on my nixos system config?
