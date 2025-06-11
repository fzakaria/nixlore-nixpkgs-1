From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmodstudio: init at 2.03.07
Date: Wed, 11 Jun 2025 18:27:03 +0000
Message-ID: <413330.rc2140820480@nixpkgs.nixlore.dev>
In-Reply-To: <413330.rc2139985739@nixpkgs.nixlore.dev>
References: <413330@nixpkgs.nixlore.dev> <413330.rc2139985739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413330#discussion_r2140820480
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +}:
> +
> +let
> +  pname = "fmodstudio";
> +  version = "2.03.07";
> +  hash = "sha256-ekYMEzbkfvW23OT1H6zKvSQsgKebKhhvu4kTGsZDfF4=";
> +
> +  fetchFmodWithLogin =

This could be another possibility, yes.
However, I see two downsides : 
- Way less coll than this download script
- Force user of fmod to download the deb package for each update.
