From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 19:16:48 +0000
Message-ID: <410912.rc2107779679@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107404289@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107404289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107779679
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -401,18 +283,104 @@ in
> [...]
> +              str
> +              bool
> +              (listOf valueType)
> +              section
> +            ])
> +            // {
> +              description = "Dovecot config value";
> +            };

yes to both, thanks - after the submodule stuff 'worked' this weekend I just went to sleep and haven't done much testing of edge-cases yet 😅
