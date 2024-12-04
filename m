From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Wed, 04 Dec 2024 13:54:03 +0000
Message-ID: <359718.rc1869564390@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.70d60751810a@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.70d60751810a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1869564390
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +# xgboost_ray,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "google-cloud-aiplatform";
> +  version = "1.73.0";
> +
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
and please add `build-system = [ setuptools ];`.
