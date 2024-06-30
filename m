From: "huskyistaken" <huskyistaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.guillotine: package manually
Date: Sun, 30 Jun 2024 18:34:21 +0000
Message-ID: <322835.rc1660230985@nixpkgs.nixlore.dev>
In-Reply-To: <322835.rc1659993827@nixpkgs.nixlore.dev>
References: <322835@nixpkgs.nixlore.dev> <322835.rc1659993827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322835#discussion_r1660230985
X-GitHub-Login: huskyistaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Guillotine is a gnome extension designed for efficiently carrying out executions of commands from a customizable menu. Simply speaking: it is a highly customizable menu that enables you to launch commands and toggle services.";
> +    homepage = "https://gitlab.com/ente76/guillotine/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ];

I wasn't sure what being a maintainer entailed, but it seems reasonable, I added myself
