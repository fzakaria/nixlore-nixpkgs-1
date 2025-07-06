From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.wl-clipboard: init at 0-unstable-2025-05-22
Date: Sun, 06 Jul 2025 14:44:54 +0000
Message-ID: <410211.rc2188364975@nixpkgs.nixlore.dev>
In-Reply-To: <410211.rc2173561289@nixpkgs.nixlore.dev>
References: <410211@nixpkgs.nixlore.dev> <410211.rc2173561289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410211#discussion_r2188364975
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  mkYaziPlugin,
> +}:
> +mkYaziPlugin {
> +  pname = "wl-clipboard.yazi";
> +  version = "0-unstable-2025-05-22";
> +
> +  installPhase = ''

I dont have a strong reason for the `initialPhase` being bfr `src`, as for `pname` and `version` it just feels right to be on topmost of the config.

Either way if its a good or bad practice, thanks for reviewing, fixing the error on the title and merging the pr. 
Also thanks llakala for checking if its documented and backing up! :)
