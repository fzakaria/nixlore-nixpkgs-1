From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakounePlugins.hop-kak: init at 0.2.0
Date: Sat, 27 Jul 2024 01:17:39 +0000
Message-ID: <328538.rc1693717543@nixpkgs.nixlore.dev>
In-Reply-To: <328538.rc1692419227@nixpkgs.nixlore.dev>
References: <328538@nixpkgs.nixlore.dev> <328538.rc1692419227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328538#discussion_r1693717543
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -131,6 +132,41 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
>      '';
>    });
>  
> +  hop-kak = rustPlatform.buildRustPackage rec {

where do you think it should go? this seems to be the file for kakoune plugins that have some build that is not just fetching.
