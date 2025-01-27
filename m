From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: tag manpage references
Date: Mon, 27 Jan 2025 13:31:54 +0000
Message-ID: <377184.rc1930534505@nixpkgs.nixlore.dev>
In-Reply-To: <377184.patch.953f72e76ec2@nixpkgs.nixlore.dev>
References: <377184@nixpkgs.nixlore.dev> <377184.patch.953f72e76ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377184#discussion_r1930534505
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -546,7 +546,7 @@ in
>          type = lib.types.lines;
>          default = "";
>          description = ''
> -          Additional entries to put verbatim into aliases file, cf. man-page aliases(8).
> +          Additional entries to put verbatim into aliases file, cf. man-page {manpage}`aliases(8)`.

Not for this PR, but having a style guide for how to refer to a manpage (man-page? Nothing?) would be nice. @NixOS/documentation-team
