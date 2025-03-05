From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tytools: 0.9.8 -> 0.9.9
Date: Wed, 05 Mar 2025 11:03:13 +0000
Message-ID: <385393.rc1981175967@nixpkgs.nixlore.dev>
In-Reply-To: <385393.patch.c14ca4ae7f94@nixpkgs.nixlore.dev>
References: <385393@nixpkgs.nixlore.dev> <385393.patch.c14ca4ae7f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385393#discussion_r1981175967
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
> @@ -5,34 +5,58 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Koromix";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-MKhh0ooDZI1Ks8vVuPRiHhpOqStetGaAhE2ulvBstxA=";
> +    repo = "rygel";
> +    tag = "tytools/${version}";
> +    sha256 = "sha256-nQZaNYOTkx79UC0RHencKIQFSYUnQ9resdmmWTmgQxA=";

Optional:

```suggestion
    hash = "sha256-nQZaNYOTkx79UC0RHencKIQFSYUnQ9resdmmWTmgQxA=";
```

Disclaimer: Yeah I know that it should be done automatically in `nixpkgs`, but since we don't have the tool to do it and that this line has been modified, as a maintainer, I have to notify it. And this is optional, so, it's a nice to have, but not blocking for proceeding further.
