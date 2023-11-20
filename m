From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add withLogTrace option
Date: Mon, 20 Nov 2023 02:45:09 +0000
Message-ID: <262952.rc1398612168@nixpkgs.nixlore.dev>
In-Reply-To: <262952.patch.258d76f551a8@nixpkgs.nixlore.dev>
References: <262952@nixpkgs.nixlore.dev> <262952.patch.258d76f551a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262952#discussion_r1398612168
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -142,6 +142,7 @@
>  , docbook_xsl
>  , docbook_xml_dtd_42
>  , docbook_xml_dtd_45
> +, withLogTrace ? false

why not make it true?
