From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 7.8.3 -> 7.9.0
Date: Tue, 18 Feb 2025 10:35:22 +0000
Message-ID: <378686.rc1959479039@nixpkgs.nixlore.dev>
In-Reply-To: <378686.patch.0884072072a2@nixpkgs.nixlore.dev>
References: <378686@nixpkgs.nixlore.dev> <378686.patch.0884072072a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378686#discussion_r1959479039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -26,15 +26,16 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "Taiko2k";
>      repo = "Tauon";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-A7JRJ0Eh0ynuwPYZFLEeqWLf6OKdN59jM2vozdpSZC8=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
