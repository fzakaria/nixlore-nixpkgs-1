From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-chip-core: add references to upstream issue
Date: Sun, 14 Jan 2024 18:43:09 +0000
Message-ID: <278923.rc1451783952@nixpkgs.nixlore.dev>
In-Reply-To: <278923.patch.527372860067@nixpkgs.nixlore.dev>
References: <278923@nixpkgs.nixlore.dev> <278923.patch.527372860067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278923#discussion_r1451783952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
> @@ -16,6 +16,7 @@
>        # Keep evaluating home-assistant, which is transitively affected
>        # by home-assistant-chip-core consuming OpenSSL 1.1. Affects roughly
>        # 800 jobs.
> +      # https://github.com/home-assistant-libs/chip-wheels/issues/24

I think we should not duplicate the link here, as we already mention the package and naturally thats the next place people will look.
