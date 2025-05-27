From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.33.2 -> 1.34.1
Date: Tue, 27 May 2025 16:52:13 +0000
Message-ID: <411444.rc2109700296@nixpkgs.nixlore.dev>
In-Reply-To: <411444.patch.88fdea3a79e4@nixpkgs.nixlore.dev>
References: <411444@nixpkgs.nixlore.dev> <411444.patch.88fdea3a79e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411444#discussion_r2109700296
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -2,22 +2,28 @@
> [...]
> -  version = "2025.1.1";
> +  version = "2025.5.0";
>  
>    suffix = lib.head (lib.match "[0-9.]*([a-z]*)" version);
>  
>    bw_web_builds = fetchFromGitHub {
>      owner = "dani-garcia";
>      repo = "bw_web_builds";

Why don't we build from https://github.com/vaultwarden/vw_web_builds/tree/v2025.5.0 instead and skip the need to apply patches?
