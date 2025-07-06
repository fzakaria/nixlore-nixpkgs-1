From: "deudz" <deudz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.waveform-seekbar: init at 0-unstable-2024-11-13
Date: Sun, 06 Jul 2025 22:51:20 +0000
Message-ID: <391936.rc2188684579@nixpkgs.nixlore.dev>
In-Reply-To: <391936.rc2183659899@nixpkgs.nixlore.dev>
References: <391936@nixpkgs.nixlore.dev> <391936.rc2183659899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391936#discussion_r2188684579
X-GitHub-Login: deudz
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

I used it because the original was throwing a compilation error
