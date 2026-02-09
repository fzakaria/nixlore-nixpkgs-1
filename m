From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 09 Feb 2026 07:10:16 +0000
Message-ID: <388463.rc2780975779@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2780975779
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -377,12 +506,31 @@ in
>        apply = v: if v != null then v else pkgs.writeText "dovecot.conf" dovecotConf;
>      };
>  
> +    mailDriver = mkOption {
> +      type = types.str;
> +      default = "maildir";
> +      example = "maildir";

Default value is actually an example so no need to repeat it.

```suggestion
```
