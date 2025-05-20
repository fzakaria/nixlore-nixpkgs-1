From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-dvd-screensaver: init at 0.0.2
Date: Tue, 20 May 2025 12:29:49 +0000
Message-ID: <409049.rc2097842307@nixpkgs.nixlore.dev>
In-Reply-To: <409049.rc2097788566@nixpkgs.nixlore.dev>
References: <409049@nixpkgs.nixlore.dev> <409049.rc2097788566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409049#discussion_r2097842307
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-uZdFP3TULECzYNKtwaxFIcFYeFYdEoJ+ZKAqh9y9MEo=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ obs-studio ];
> +
> +  meta = with lib; {

Updated as requested.
