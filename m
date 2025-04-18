From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cagebreak: 2.3.1 -> 2.4.0
Date: Fri, 18 Apr 2025 14:26:04 +0000
Message-ID: <397785.rc2050706540@nixpkgs.nixlore.dev>
In-Reply-To: <397785.patch.35a51b5e9234@nixpkgs.nixlore.dev>
References: <397785@nixpkgs.nixlore.dev> <397785.patch.35a51b5e9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397785#discussion_r2050706540
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
> @@ -23,18 +23,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "project-repo";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-GAANZIEUtuONPBpk0E3fErgOZtm3wB+gWJNwfO6VOTo=";
> +    repo = "cagebreak";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
Not blocking, but let's use the opportunity when touching the file already
