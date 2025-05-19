From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Mon, 19 May 2025 13:55:31 +0000
Message-ID: <408307.rc2095773268@nixpkgs.nixlore.dev>
In-Reply-To: <408307.patch.263297b4e5d3@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev> <408307.patch.263297b4e5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#discussion_r2095773268
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -48,16 +52,24 @@ in
>          default = "en_US.UTF-8";
>          example = "nl_NL.UTF-8";
>          description = ''
> -          The default locale.  It determines the language for program
> -          messages, the format for dates and times, sort order, and so on.
> +          The default locale. It determines the language for program messages,
> +          the format for dates and times, sort order, and so on.
>            It also determines the character set, such as UTF-8.

The last line in this description needs to be updated or removed, I think. It is now possible to set e.g. `defaultLocale = de_DE` and `defaultCharset = ISO-8859-1`, in which case the character set is not determined by this option.
