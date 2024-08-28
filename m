From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Wed, 28 Aug 2024 05:30:15 +0000
Message-ID: <337855.rc1734013957@nixpkgs.nixlore.dev>
In-Reply-To: <337855.patch.5ad11f7f8d3f@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev> <337855.patch.5ad11f7f8d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#discussion_r1734013957
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
> @@ -17,16 +17,16 @@
>  
>  buildPythonPackage rec {
>    pname = "av";
> -  version = "12.3.0";
> +  version = "12.3.0-unstable-2024-08-19";

I assume a release is imminent and we wait for that?

Otherwise I say we do this in a separate PR. Unpinning is a secondary goal, we should get everything that isn't pinned upgraded first.
