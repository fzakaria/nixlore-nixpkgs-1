From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-{personalization-gui,manager-qt}: drop
Date: Sun, 08 Jun 2025 16:49:18 +0000
Message-ID: <414645.rc2134766399@nixpkgs.nixlore.dev>
In-Reply-To: <414645.patch.25f6c2b25360@nixpkgs.nixlore.dev>
References: <414645@nixpkgs.nixlore.dev> <414645.patch.25f6c2b25360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414645#discussion_r2134766399
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2107,6 +2107,8 @@ mapAliases {
>    yandex-browser-corporate = throw "'yandex-browser-corporate' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
>    youtrack_2022_3 = throw "'youtrack_2022_3' has been removed as it was deprecated. Please update to the 'youtrack' package."; # Added 2024-10-17
>    yrd = throw "'yrd' has been removed, as it was broken and unmaintained"; # added 2024-05-27
> +  yubikey-manager-qt = throw "'yubikey-personalization-gui' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07

The message is wrong here 😅
