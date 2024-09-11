From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 21:00:15 +0000
Message-ID: <340452.rc1755604850@nixpkgs.nixlore.dev>
In-Reply-To: <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.patch.51aef637353f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1755604850
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -113,920 +113,950 @@ Now that this is out of the way. To add a package to Nixpkgs:
> [...]
> +      hash = "sha256-uRcxaCjd+WAuGrXOmGfFeu79cUILwkRdBu48mwcBE7g=";
> +    })
> +  ];
> +}
> +```
> -A "Vulnerability roundup" issue usually respects the following format:
> +Otherwise, you can add a `.patch` file to the `nixpkgs` repository.
> +In the interest of keeping our maintenance burden and the size of nixpkgs to a minimum, only do this for patches that are unique to `nixpkgs` or that have been proposed upstream but are not merged yet, cannot be easily fetched or have a high chance to disappear in the future due to unstable or unreliable URLs.

```suggestion
Otherwise, you can add a `.patch` file to the Nixpkgs repository.
In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, only do this for patches that are unique to Nixpkgs or that have been proposed upstream but are not merged yet, cannot be easily fetched or have a high chance to disappear in the future due to unstable or unreliable URLs.
```
