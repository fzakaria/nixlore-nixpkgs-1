From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.guillotine: package manually
Date: Thu, 27 Jun 2024 08:12:53 +0000
Message-ID: <322835.rc1656673936@nixpkgs.nixlore.dev>
In-Reply-To: <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
References: <322835@nixpkgs.nixlore.dev> <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322835#discussion_r1656673936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cp README.md "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Guillotine is a gnome extension designed for efficiently carrying out executions of commands from a customizable menu. Simply speaking: it is a highly customizable menu that enables you to launch commands and toggle services.";
> +    homepage = "https://gitlab.com/ente76/guillotine/";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
