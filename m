From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Tue, 01 Apr 2025 08:14:15 +0000
Message-ID: <394954.rc2022373068@nixpkgs.nixlore.dev>
In-Reply-To: <394954.patch.74d8a5f07280@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.patch.74d8a5f07280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2022373068
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-perfecthash/default.nix b/pkgs/development/python-modules/swh-perfecthash/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-mock
> +  ];
> +
> +  meta = {
> +    description = "A perfect hash table for software heritage object storage";

```suggestion
    description = "Perfect hash table for software heritage object storage";
```
