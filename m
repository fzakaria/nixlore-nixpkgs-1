From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Tue, 12 Aug 2025 13:12:41 +0000
Message-ID: <391587.rc2269804289@nixpkgs.nixlore.dev>
In-Reply-To: <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev> <391587.patch.789e4447e738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#discussion_r2269804289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +}:
> +python3.pkgs.buildPythonApplication {
> +  pyproject = true;
> +
> +  pname = "git-of-theseus";
> +  version = "0-unstable-2023-02-13";

```suggestion
  pname = "git-of-theseus";
  version = "0-unstable-2023-02-13";
  pyproject = true;

```
