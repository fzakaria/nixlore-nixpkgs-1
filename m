From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Sat, 08 Mar 2025 22:24:37 +0000
Message-ID: <379703.c2708511087@nixpkgs.nixlore.dev>
In-Reply-To: <379703@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#issuecomment-2708511087
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vet nixpkgs has a catch-22 in its vetting. Basically you cannot add things to all-packages.nix, but it also says in its suggestion to add things to all-packages.nix if it is internal.
```
   - If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
```
So there is no way to do it and also pass vet-nixpkgs it seems. @NixOS/nixpkgs-vet
