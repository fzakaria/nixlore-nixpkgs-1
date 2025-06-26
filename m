From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qnial: drop
Date: Thu, 26 Jun 2025 17:56:36 +0000
Message-ID: <420299.rc2169605822@nixpkgs.nixlore.dev>
In-Reply-To: <420299.patch.1ba4241cbd61@nixpkgs.nixlore.dev>
References: <420299@nixpkgs.nixlore.dev> <420299.patch.1ba4241cbd61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420299#discussion_r2169605822
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1667,6 +1667,7 @@ mapAliases {
>    qbittorrent-qt5 = throw "'qbittorrent-qt5' has been removed as qBittorrent 5 dropped support for Qt 5. Please use 'qbittorrent'"; # Added 2024-09-30
>    qcsxcad = throw "'qcsxcad' has been renamed to/replaced by 'libsForQt5.qcsxcad'"; # Converted to throw 2024-10-17
>    qflipper = qFlipper; # Added 2022-02-11
> +  qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-6-26

```suggestion
  qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-06-26
```
