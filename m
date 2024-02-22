From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Thu, 22 Feb 2024 20:07:29 +0000
Message-ID: <287864.rc1499878548@nixpkgs.nixlore.dev>
In-Reply-To: <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1499878548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "Gorialis";
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-BWnuk6h80cKwRECyTuRvnYnTC78219oraeTNoqWDd1c=";
> +  };
> +  patches = [
> +    (fetchpatch {
> +      # Upstream has not yet made a release containing this commit.

```suggestion
      # add entrypoint to install script
```
that information is way more important for us
