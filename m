From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mailspring
Date: Mon, 09 Jun 2025 13:49:52 +0000
Message-ID: <414188.rc2135762848@nixpkgs.nixlore.dev>
In-Reply-To: <414188.rc2135745360@nixpkgs.nixlore.dev>
References: <414188@nixpkgs.nixlore.dev> <414188.rc2135745360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414188#discussion_r2135762848
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mailspring.nix b/nixos/modules/programs/mailspring.nix
> @@ -0,0 +1,129 @@
> [...]
> +        "gnome-keyring"
> +        "gnome-libsecret"
> +        "kwallet"
> +        "kwallet5"
> +        "kwallet6"
> +        "pass"
> +      ];
> +      description = "e.g. kwallet6 or gnome-libsecret";

Forget it, I suddenly feel that AI may not be so bad sometimes 😅 for example the period only appears in line 104
