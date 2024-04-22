From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromedriver,{,ungoogled-}chromium: 123.0.6312.{86,105} -> 123.0.6312.122
Date: Mon, 22 Apr 2024 17:30:11 +0000
Message-ID: <303377.rc1575128471@nixpkgs.nixlore.dev>
In-Reply-To: <303377.patch.9072edec01ee@nixpkgs.nixlore.dev>
References: <303377@nixpkgs.nixlore.dev> <303377.patch.9072edec01ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303377#discussion_r1575128471
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.nix b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
> @@ -28,12 +28,12 @@
>          version = "2024-02-19";
>        };
>        ungoogled-patches = {
> -        hash = "sha256-81SoZBOAAV0cAVzz3yOzBstRW3vWjmkFoFNjYdPnme4=";
> -        rev = "123.0.6312.105-1";
> +        hash = "sha256-ojKIAkJB/gfg6scCxUYNAGx4lsquAaCySBDcUCFLqSU=";
> +        rev = "d5773b0fb696ef107cc6df6a94cbe732c9e905f9";

I accidentally used the commit on master here instead of the proper tag.
