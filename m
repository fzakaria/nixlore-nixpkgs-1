From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 15:00:37 +0000
Message-ID: <305538.rc1597654204@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597566070@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597566070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597654204
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +    bool
> +    ints
> +    enum
> +    nullOr
> +    path
> +    ;
> +
> +  mkCyrusConfig =

I split them in several functions. It may be easier to read now.
