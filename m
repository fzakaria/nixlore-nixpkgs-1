From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: drop
Date: Tue, 10 Jun 2025 11:20:44 +0000
Message-ID: <415550.rc2137631212@nixpkgs.nixlore.dev>
In-Reply-To: <415550.patch.26b29edc7abc@nixpkgs.nixlore.dev>
References: <415550@nixpkgs.nixlore.dev> <415550.patch.26b29edc7abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415550#discussion_r2137631212
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2111,6 +2111,7 @@ mapAliases {
>    yandex-browser-beta = throw "'yandex-browser-beta' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
>    yandex-browser-corporate = throw "'yandex-browser-corporate' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
>    youtrack_2022_3 = throw "'youtrack_2022_3' has been removed as it was deprecated. Please update to the 'youtrack' package."; # Added 2024-10-17
> +  yabar = throw "'yabar' has been removed as the upstream project was archived"; # Added 2025-06-10

`yabar-unstable` needs one too
