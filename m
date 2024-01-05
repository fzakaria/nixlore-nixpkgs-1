From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klocalizer: init at 4.5.1
Date: Fri, 05 Jan 2024 18:06:01 +0000
Message-ID: <278970.rc1443201552@nixpkgs.nixlore.dev>
In-Reply-To: <278970.patch.5fd3c977f8e3@nixpkgs.nixlore.dev>
References: <278970@nixpkgs.nixlore.dev> <278970.patch.5fd3c977f8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278970#discussion_r1443201552
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klocalizer/package.nix b/pkgs/by-name/kl/klocalizer/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    regex
> +    whatthepatch
> +    requests
> +  ];
> +
> +  meta = {
> +    description = "Linux Kconfig constraint SAT/SMT solver";
> +    license = [ lib.licenses.gpl2 ];

```suggestion
    license = [ lib.licenses.gpl2Plus ];
```

https://github.com/paulgazz/kmax/blob/d0fe92db13ca97140385cd39977d937d1ee92d4c/GPL-2.0#L4
