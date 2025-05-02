From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fprint_grosshack: init at 0.3.0
Date: Fri, 02 May 2025 07:03:32 +0000
Message-ID: <402506.rc2071190172@nixpkgs.nixlore.dev>
In-Reply-To: <402506.rc2071064585@nixpkgs.nixlore.dev>
References: <402506@nixpkgs.nixlore.dev> <402506.rc2071064585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402506#discussion_r2071190172
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_fprint_grosshack/package.nix b/pkgs/by-name/pa/pam_fprint_grosshack/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  env = {
> +    PKG_CONFIG_DBUS_1_INTERFACES_DIR = "${placeholder "out"}/share/dbus-1/interfaces";
> +    PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
> +    PKG_CONFIG_DBUS_1_DATADIR = "${placeholder "out"}/share";
> +  };
> +

It appears nix-update chose to swap out the version for 0.1.0 instead of 0.3.0; how do I control this behavior?
`Update 0.3.0 -> 0.1.0 in /home/agvantibo/Downloads/Builds/nixpkgs/pkgs/by-name/pa/pam_fprint_grosshack/package.nix`
