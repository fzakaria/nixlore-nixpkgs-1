From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Thu, 16 May 2024 20:56:33 +0000
Message-ID: <310701.rc1604030741@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1603785128@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1603785128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1604030741
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "0.16.13";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "zotify-dev";
> +    repo = "zotify";
> +    rev = "5da27d32a1f522e80a3129c61f939b1934a0824a";

Putting a comment explaining that then would probably be good, even if it's just "Repository has no version tags."
