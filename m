From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Tue, 01 Apr 2025 05:45:20 +0000
Message-ID: <354190.rc2022180674@nixpkgs.nixlore.dev>
In-Reply-To: <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev> <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#discussion_r2022180674
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
> @@ -1,25 +1,79 @@
> [...]
> +  doxygen,
> +  libxslt,
> +  mm-common,
> +  fop,
> +  dblatex,
>  
> +  buildManual ? false,
> +  buildPdf ? false,

Shouldn’t this be `buildPDF`? This would match more with the casing of most of Nixpkgs (`fromJSON`, `toYAML`, `importTOML`, `manualHTML`, `escapeXML`, `isJavaScript`, `isBSD`, `createLocalPostgreSQL`, `useSharedSQLite`, & so on).
