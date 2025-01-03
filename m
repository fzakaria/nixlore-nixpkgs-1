From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: init at 0.4.3
Date: Fri, 03 Jan 2025 07:33:16 +0000
Message-ID: <369358.rc1901530905@nixpkgs.nixlore.dev>
In-Reply-To: <369358.patch.3c321b3f03f3@nixpkgs.nixlore.dev>
References: <369358@nixpkgs.nixlore.dev> <369358.patch.3c321b3f03f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369358#discussion_r1901530905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/jurkovic-nikola/OpenLinkHub";
> +    platforms = lib.platforms.linux;
> +    description = "Open source interface for iCUE LINK Hub and other Corsair AIOs, Hubs for Linux";
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "OpenLinkHub";
> +    changelog = "https://github.com/jurkovic-nikola/OpenLinkHub/releases/tag/${version}";

Usually, we would have `description` then `homepage` then `changelog` then the rest.
But as there are no clear guidelines, this is not a blocker.
