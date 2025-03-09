From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.14.29
Date: Sun, 09 Mar 2025 16:58:50 +0000
Message-ID: <388384.rc1986370378@nixpkgs.nixlore.dev>
In-Reply-To: <388384.rc1986330044@nixpkgs.nixlore.dev>
References: <388384@nixpkgs.nixlore.dev> <388384.rc1986330044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388384#discussion_r1986370378
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      categories = [ "Network" ];
> +      startupNotify = true;
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

should `with lib.maintainers;` also be inlined?
