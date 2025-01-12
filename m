From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sun, 12 Jan 2025 00:07:27 +0000
Message-ID: <368017.rc1912318045@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1912022515@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1912022515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1912318045
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Open source gamepad-native game launcher and overlay";
> +    homepage = "https://github.com/ShadowBlip/OpenGamepadUI";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;

I briefly looked into this. It looks like Godot right now only supports compiling to x86-64.
