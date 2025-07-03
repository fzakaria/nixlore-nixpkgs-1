From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.waveform-seekbar: init at 0-unstable-2024-11-13
Date: Thu, 03 Jul 2025 20:01:11 +0000
Message-ID: <391936.rc2183659899@nixpkgs.nixlore.dev>
In-Reply-To: <391936.patch.e12b4d1105fd@nixpkgs.nixlore.dev>
References: <391936@nixpkgs.nixlore.dev> <391936.patch.e12b4d1105fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391936#discussion_r2183659899
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix b/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "0-unstable-2024-11-13";
> +
> +  src = fetchFromGitHub {
> +    owner = "Jbsco";
> +    repo = "ddb_waveform_seekbar";
> +    rev = "2e5ea867a77e37698524d22f41fc59ffae16e63d";
> +    hash = "sha256-m6lBF+Yq1gah6kjb9VvIsjVg1i++08JPLzcLLMt+8J8=";
> +  };

This seems to be a fork of the original repository. You should mention this in a comment and explain why. The problem is that, the fork is not necessarily as long-lived as the original - but if that's required to even build, then so be it.
