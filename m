From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Fri, 16 Feb 2024 18:45:59 +0000
Message-ID: <286496.rc1492857984@nixpkgs.nixlore.dev>
In-Reply-To: <286496.rc1489699812@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.rc1489699812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1492857984
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/nf-core/default.nix b/pkgs/applications/science/biology/nf-core/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, trogon
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nf-core";
> +  version = "2.12.1";
> +  pyproject = true;
> +

Also didn't know this was a thing!
