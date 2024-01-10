From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Wed, 10 Jan 2024 20:52:25 +0000
Message-ID: <280039.rc1447955288@nixpkgs.nixlore.dev>
In-Reply-To: <280039.r1814154002@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.r1814154002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1447955288
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/poptracker/default.nix b/pkgs/applications/misc/poptracker/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "poptracker";
> +  version = "0.25.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "black-sliver";
> +    repo = "PopTracker";
> +    rev = "5f3b4b1008a157dd82ec83a3f3c8ab40bb1ded48";

You can use the release tag to fetch it from GitHub. 
```suggestion
    rev = "v${version}";
```
