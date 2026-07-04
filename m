From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshamble: init at 0.3.9
Date: Sat, 04 Jul 2026 07:04:10 +0000
Message-ID: <386304.rc3522745507@nixpkgs.nixlore.dev>
In-Reply-To: <386304.patch.e5bb833e0e3c@nixpkgs.nixlore.dev>
References: <386304@nixpkgs.nixlore.dev> <386304.patch.e5bb833e0e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386304#discussion_r3522745507
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshamble/package.nix b/pkgs/by-name/ss/sshamble/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "sshamble";
> +  version = "0.3.9";
> +

```suggestion

  __structuredAttrs = true;

```
To fix the CI failure
