From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Sat, 24 Feb 2024 22:00:39 +0000
Message-ID: <287805.rc1501704149@nixpkgs.nixlore.dev>
In-Reply-To: <287805.patch.36e51d7cbfc9@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev> <287805.patch.36e51d7cbfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#discussion_r1501704149
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
> @@ -11,19 +11,16 @@
> [...]
>  
>    inherit enableXWayland isNixOS systemdSupport trayEnabled;
>    src = fetchFromGitHub {
>      owner = "swaywm";
>      repo = "sway";
>      rev = finalAttrs.version;
> -    hash = "sha256-WxnT+le9vneQLFPz2KoBduOI+zfZPhn1fKlaqbPL6/g=";
> +    hash = "sha256-1NhXFRVV+jMcjs+p8MK+4imt8yBBAEuzl/1aAcS+bPM=";

```suggestion
    hash = "sha256-/6+iDkQfdLcL/pTJaqNc6QdP4SRVOYLjfOItEu/bZtg=";
```
