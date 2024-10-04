From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manifold3d: init at 2.5.1
Date: Fri, 04 Oct 2024 07:04:12 +0000
Message-ID: <344375.rc1787254630@nixpkgs.nixlore.dev>
In-Reply-To: <344375.patch.a52f0060b645@nixpkgs.nixlore.dev>
References: <344375@nixpkgs.nixlore.dev> <344375.patch.a52f0060b645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344375#discussion_r1787254630
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manifold3d/default.nix b/pkgs/development/python-modules/manifold3d/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pname = "manifold3d";
> +  version = "2.5.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "elalish";
> +    repo = "manifold";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
This is preferred in order to prevent branch/tag mismatch.
