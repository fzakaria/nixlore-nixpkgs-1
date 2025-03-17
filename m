From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altus: init at 5.6.0
Date: Mon, 17 Mar 2025 13:26:04 +0000
Message-ID: <390663.rc1998729572@nixpkgs.nixlore.dev>
In-Reply-To: <390663.rc1998722042@nixpkgs.nixlore.dev>
References: <390663@nixpkgs.nixlore.dev> <390663.rc1998722042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390663#discussion_r1998729572
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    wrapProgram "$out/bin/altus" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +  '';
> +
> +  meta = {
> +    description = "Client for WhatsApp Web with themes, notifications and multiple accounts support";
> +    homepage = "https://github.com/amanharwara/altus";
> +    changelog = "https://github.com/amanharwara/altus/releases";

I usually like to keep it this way as it shows a wide view of release history, with changelog for every version.
