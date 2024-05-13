From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: init at 1.1.2
Date: Mon, 13 May 2024 14:18:21 +0000
Message-ID: <310718.rc1598556875@nixpkgs.nixlore.dev>
In-Reply-To: <310718.rc1597562753@nixpkgs.nixlore.dev>
References: <310718@nixpkgs.nixlore.dev> <310718.rc1597562753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310718#discussion_r1598556875
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src =
> +    fetchFromGitHub {
> +      owner = "MHNightCat";
> +      repo = "superfile";
> +      rev = "v${version}";
> +      hash = "sha256-Cn03oPGT+vCZQcC62p7COx8N8BGgra+qQaZyF+osVsA=";
> +    }
> +    + "/src";

I'm sorry. I'll read the description and use it next time.
