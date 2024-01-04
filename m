From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 04 Jan 2024 08:20:37 +0000
Message-ID: <278454.rc1441459681@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1440441616@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1440441616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1441459681
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,108 @@
> [...]
> +        # LDAP_QUERY_BIND=""
> +        # LDAP_QUERY_PASSWORD=""
> +        # LDAP_USER_FILTER="(&(|({id_attribute}={input})({mail_attribute}={input}))(objectClass=person))"
> +
> +        # LDAP_ADMIN_FILTER=""
> +        # LDAP_ID_ATTRIBUTE=uid
> +        # LDAP_NAME_ATTRIBUTE=name
> +        # LDAP_MAIL_ATTRIBUTE=mail

Ok I tried to do it like this, it should be much better now !
Also, I noticed the case difference between booleans, but frankly I'm too scared to attempt to put everything in a case, as it may screw up env var "parsing" inside the Python code
