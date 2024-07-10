From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 10:17:54 +0000
Message-ID: <320189.rc1672010238@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672010238
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [ pytest ];
> +
> +  meta = {
> +    changelog =
> +      "https://gitlab.com/dmt-development/dmt-core/-/blob/Version_${version}/CHANGELOG?ref_type=tags";
> +    description =
> +      "Python tool to help modeling engineers extract model parameters, run circuit and TCAD simulations and automate infrastructure.";

Has this been produced by the rfc style formatter or is this based on some verbal description of a wanted formatting result? I am only aware of these being single lines per key. =>

```suggestion
    changelog = "https://gitlab.com/dmt-development/dmt-core/-/blob/Version_${version}/CHANGELOG?ref_type=tags";
    description = "Python tool to help modeling engineers extract model parameters, run circuit and TCAD simulations and automate infrastructure.";
```
