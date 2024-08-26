From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snapcast: 0.28.0 -> 0.29.0
Date: Mon, 26 Aug 2024 02:24:10 +0000
Message-ID: <337365.rc1730571931@nixpkgs.nixlore.dev>
In-Reply-To: <337365.patch.02480ddfce77@nixpkgs.nixlore.dev>
References: <337365@nixpkgs.nixlore.dev> <337365.patch.02480ddfce77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337365#discussion_r1730571931
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "0.29.0";
>  
>    src = fetchFromGitHub {
>      owner  = "badaix";
>      repo   = "snapcast";
>      rev    = "v${version}";
> -    sha256 = "sha256-XxpiLojs1TI3qM7yXS+OPcHKo6pLcfJ+Eop7GjQ4HQw=";
> +    sha256 = "sha256-FWOGBXYWLHHZhvC5/BpkDd70ZupzALZ3ks3qTcrtwKQ=";

```suggestion
    hash = "sha256-FWOGBXYWLHHZhvC5/BpkDd70ZupzALZ3ks3qTcrtwKQ=";
```
