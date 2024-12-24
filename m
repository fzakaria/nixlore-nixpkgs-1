From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docling: init at 2.17.0
Date: Tue, 24 Dec 2024 08:10:22 +0000
Message-ID: <359783.rc1896521942@nixpkgs.nixlore.dev>
In-Reply-To: <359783.patch.b01185388fd1@nixpkgs.nixlore.dev>
References: <359783@nixpkgs.nixlore.dev> <359783.patch.b01185388fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359783#discussion_r1896521942
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docling/package.nix b/pkgs/by-name/do/docling/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pname = "docling";
> +  version = "2.8.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "DS4SD";
> +    repo = "docling";
> +    rev = "v${version}";

We can now use `tag`
