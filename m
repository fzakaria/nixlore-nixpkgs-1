From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: drop
Date: Tue, 10 Jun 2025 13:42:50 +0000
Message-ID: <415550.rc2137944107@nixpkgs.nixlore.dev>
In-Reply-To: <415550.patch.26b29edc7abc@nixpkgs.nixlore.dev>
References: <415550@nixpkgs.nixlore.dev> <415550.patch.26b29edc7abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415550#discussion_r2137944107
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2111,6 +2111,8 @@ mapAliases {
>    yandex-browser-beta = throw "'yandex-browser-beta' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
>    yandex-browser-corporate = throw "'yandex-browser-corporate' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
>    youtrack_2022_3 = throw "'youtrack_2022_3' has been removed as it was deprecated. Please update to the 'youtrack' package."; # Added 2024-10-17
> +  yabar = throw "'yabar' has been removed as the upstream project was archived"; # Added 2025-06-10
> +  yabar-unstable = yabar;

Oops, missed it at first, but this line is missing the date
```suggestion
  yabar-unstable = yabar; # Added 2025-06-10
```

The script which bulk-removes old aliases doesn't really parse nix code, and certainly doesn't resolve `let`-bindings
