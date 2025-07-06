From: "deudz" <deudz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.waveform-seekbar: init at 0-unstable-2024-11-13
Date: Sun, 06 Jul 2025 22:50:42 +0000
Message-ID: <391936.rc2188684395@nixpkgs.nixlore.dev>
In-Reply-To: <391936.rc2183660370@nixpkgs.nixlore.dev>
References: <391936@nixpkgs.nixlore.dev> <391936.rc2183660370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391936#discussion_r2188684395
X-GitHub-Login: deudz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix b/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Waveform Seekbar plugin for DeaDBeeF audio player";
> +    homepage = "https://github.com/cboxdoerfer/ddb_waveform_seekbar";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.deudz ];
> +  };

done
