From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Sun, 16 Feb 2025 06:54:19 +0000
Message-ID: <381668.rc1957254766@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#discussion_r1957254766
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biber-for-tectonic/package.nix b/pkgs/by-name/bi/biber-for-tectonic/package.nix
> @@ -0,0 +1,4 @@
> +/**
> +  refer to `pkgs.tectonic` for the definition
> +*/
> +{ tectonic }: tectonic.biber

By `pkgs/by-name` stubs I mean e.g. this
