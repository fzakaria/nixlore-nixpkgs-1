From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manicode: init at 1.0.94
Date: Tue, 29 Oct 2024 17:23:57 +0000
Message-ID: <350352.rc1821268188@nixpkgs.nixlore.dev>
In-Reply-To: <350352.rc1820045941@nixpkgs.nixlore.dev>
References: <350352@nixpkgs.nixlore.dev> <350352.rc1820045941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350352#discussion_r1821268188
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manicode/package.nix b/pkgs/by-name/ma/manicode/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "manicode";
> +  version = "1.0.94";
> +
> +  src = fetchzip {
> +    url = "https://registry.npmjs.org/${pname}/-/${pname}-${version}.tgz";

Done
