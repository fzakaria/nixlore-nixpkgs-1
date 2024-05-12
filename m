From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 07:05:32 +0000
Message-ID: <305538.rc1597567501@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597567501
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +
> +    debug = mkEnableOption ("enable debugging on cyrus master");
> +    listenQueue = mkOption {
> +      type = int;
> +      default = 32;
> +      description = ''
> +        Socket listen queue backlog size
> +        See listen(2). Default is 32, you may want to increase this number if you have a very high connection rate

```
Socket listen queue backlog size (see listen(2)).

Default is 32, which may be increased if you have a very high connection rate.
```
