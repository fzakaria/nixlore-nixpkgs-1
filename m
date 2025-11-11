From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpac: add ffmpeg support & refactor
Date: Tue, 11 Nov 2025 00:23:19 +0000
Message-ID: <424904.rc2512403756@nixpkgs.nixlore.dev>
In-Reply-To: <424904.rc2512203282@nixpkgs.nixlore.dev>
References: <424904@nixpkgs.nixlore.dev> <424904.rc2512203282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424904#discussion_r2512403756
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14539,4 +14539,8 @@ with pkgs;
>    davis = callPackage ../by-name/da/davis/package.nix {
>      php = php83; # https://github.com/tchapi/davis/issues/195
>    };
> +
> +  gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {

I'll try to avoid it next time.
