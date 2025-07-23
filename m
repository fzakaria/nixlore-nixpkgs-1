From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldap-manager: init at 1.1.4
Date: Wed, 23 Jul 2025 09:40:34 +0000
Message-ID: <425497.rc2224991859@nixpkgs.nixlore.dev>
In-Reply-To: <425497.rc2224913144@nixpkgs.nixlore.dev>
References: <425497@nixpkgs.nixlore.dev> <425497.rc2224913144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425497#discussion_r2224991859
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/ldap-manager $out/bin/ldap-passwd
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = false;

Hi,

Because im go to fix that upstream.
Better to switch draft, I forgot this point my bad.

Best Regards
