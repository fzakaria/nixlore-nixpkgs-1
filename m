From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Sun, 27 Apr 2025 08:27:06 +0000
Message-ID: <402220.rc2062559495@nixpkgs.nixlore.dev>
In-Reply-To: <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev> <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#discussion_r2062559495
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +      --replace-fail '/usr/bin/faugus-run' "$out/bin/.faugus-run-wrapped" \
> +      --replace-fail '/usr/bin/faugus-proton-manager' "$out/bin/.faugus-proton-manager-wrapped" \
> +      --replace-fail '/usr/bin/umu-run' "${lib.getExe' umu-launcher "umu-run"}" \
> +      --replace-fail '/usr/bin/mangohud' "${lib.getExe' mangohud "mangohud"}" \
> +      --replace-fail '/usr/bin/gamemoderun' "${lib.getExe' gamemode "gamemoderun"}" \
> +      --replace-fail 'canberra-gtk-play' "${lib.getExe' libcanberra-gtk3 "canberra-gtk-play"}" \
> +      --replace-fail 'icoextract' "${lib.getExe' icoextract "icoextract"}" \
> +      --replace-fail 'shutil.copy(' 'shutil.copyfile('

Isn't this an upstream bug that we're fixing?
