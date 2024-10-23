From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-the-package-names: init at 2.0.2042
Date: Wed, 23 Oct 2024 20:11:06 +0000
Message-ID: <333991.rc1813467654@nixpkgs.nixlore.dev>
In-Reply-To: <333991.patch.8b88cf15ae17@nixpkgs.nixlore.dev>
References: <333991@nixpkgs.nixlore.dev> <333991.patch.8b88cf15ae17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333991#discussion_r1813467654
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/all-the-package-names/package.nix b/pkgs/by-name/al/all-the-package-names/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "all-the-package-names";
> +  version = "2.0.1669";

```suggestion
  version = "2.0.1815";
```
