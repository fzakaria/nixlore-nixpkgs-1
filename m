From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-discord-rpc: init at 0.4.0
Date: Wed, 28 May 2025 02:38:34 +0000
Message-ID: <411588.rc2110762761@nixpkgs.nixlore.dev>
In-Reply-To: <411588.patch.59b7e9b9d1b1@nixpkgs.nixlore.dev>
References: <411588@nixpkgs.nixlore.dev> <411588.patch.59b7e9b9d1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411588#discussion_r2110762761
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpris-discord-rpc/package.nix b/pkgs/by-name/mp/mpris-discord-rpc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    substitute $src/mpris-discord-rpc.service $out/etc/systemd/user/mpris-discord-rpc.service \
> +      --replace-fail /usr/bin/mpris-discord-rpc $out/bin/${finalAttrs.meta.mainProgram}
> +  '';
> +
> +  meta = {
> +    description = "Linux Discord rich presence for music, using MPRIS with album cover and progress bar support";
> +    homepage = "https://github.com/patryk-ku/mpris-discord-rpc";
> +    changelog = "https://github.com/patryk-ku/mpris-discord-rpc/blob/${finalAttrs.src.rev}/CHANGELOG.md";

tag if used, change here
