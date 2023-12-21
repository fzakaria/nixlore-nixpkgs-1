From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: add support for sieve extensions, in particular imapsieve and pipe
Date: Thu, 21 Dec 2023 11:11:20 +0000
Message-ID: <275031.rc1433929337@nixpkgs.nixlore.dev>
In-Reply-To: <275031.patch.7004ee65c2d2@nixpkgs.nixlore.dev>
References: <275031@nixpkgs.nixlore.dev> <275031.patch.7004ee65c2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275031#discussion_r1433929337
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -459,4 +622,5 @@ in
>  
>    };
>  
> +  meta.maintainers = [lib.maintainers.dblsaiko];

```suggestion
  meta.maintainers = [ lib.maintainers.dblsaiko ];
```
