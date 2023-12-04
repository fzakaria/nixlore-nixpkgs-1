From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Home Assistant Custom Component Errata
Date: Mon, 04 Dec 2023 21:24:39 +0000
Message-ID: <269940.rc1414517289@nixpkgs.nixlore.dev>
In-Reply-To: <269940.patch.01616e5331d2@nixpkgs.nixlore.dev>
References: <269940@nixpkgs.nixlore.dev> <269940.patch.01616e5331d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269940#discussion_r1414517289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -40,12 +40,27 @@ buildHomeAssistantComponent {
> [...]
> +## Package attribute
>  
> -Apply the same normalization rules as defined for python packages in
> -[PEP503](https://peps.python.org/pep-0503/#normalized-names).
> -The name should be lowercased and dots, underlines or multiple
> -dashes should all be replaced by a single dash.
> +The attribute must be composed of both the repository owner as well as
> +the domain name as found in the manifest.

```suggestion
the domain name as found in the manifest.json.
```
