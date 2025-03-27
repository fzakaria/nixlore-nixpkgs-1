From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-5_2: remove
Date: Thu, 27 Mar 2025 09:51:33 +0000
Message-ID: <391696.rc2016103202@nixpkgs.nixlore.dev>
In-Reply-To: <391696.rc2016071763@nixpkgs.nixlore.dev>
References: <391696@nixpkgs.nixlore.dev> <391696.rc2016071763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391696#discussion_r2016103202
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -642,8 +642,9 @@ mapAliases {
>    graylog-4_0 = throw "graylog 4.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 4.x to latest series."; # Added 2023-10-09
>    graylog-4_3 = throw "graylog 4.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 4.x to latest series."; # Added 2023-10-09
>    graylog-5_0 = throw "graylog 5.0.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 5.0.x to latest series."; # Added 2024-02-15
> -  green-pdfviewer = throw "'green-pdfviewer' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
>    graylog-5_1 = throw "graylog 5.1.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 5.1.x to latest series."; # Added 2024-10-16
> +  graylog-5_2 = throw "graylog 5.2 is EOL. Please consider downgrading nixpkgs if you need an upgrade from 5.2 to latest series."; # Added 2025-03-21
> +  green-pdfviewer = throw "'green-pdfviewer' has been removed due to lack of maintenance upstream."; # Added 2024-12-04

This line has been moved here from [above](https://github.com/NixOS/nixpkgs/pull/391696/files#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3L645) to restore lexicographical ordering.
