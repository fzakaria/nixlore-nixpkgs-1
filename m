From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Sun, 21 Sep 2025 17:27:52 +0000
Message-ID: <402741.rc2366318299@nixpkgs.nixlore.dev>
In-Reply-To: <402741.r3250098239@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev> <402741.r3250098239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#discussion_r2366318299
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf
> @@ -26,6 +26,15 @@ items:
>                      Learn more at <a href=\"https://kde.org/plasma-desktop/\">kde.org/plasma-desktop</a></html>"
>        screenshot: "images/plasma6.jpg"
> 
> +    - id: cosmic
> +      packages: [ cosmic ]
> +      name: COSMIC

This should probably say "COSMIC (BETA)" to clearly indicate that its status.
