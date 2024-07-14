From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pysolfc: 2.21.0 -> 3.0.0
Date: Sun, 14 Jul 2024 16:26:52 +0000
Message-ID: <326917.rc1677165686@nixpkgs.nixlore.dev>
In-Reply-To: <326917.patch.6443d5e31f07@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev> <326917.patch.6443d5e31f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917#discussion_r1677165686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pysolfc/sources.nix b/pkgs/by-name/py/pysolfc/sources.nix
> @@ -0,0 +1,45 @@
> [...]
> +        owner = "shlomif";
> +        repo = "PysolFC";
> +        rev = "pysolfc-${self.version}";
> +        hash = "sha256-i87sx4ir+XWk7RxF9B/R4DoOcZLVN3L1INF4hAnxWyQ=";
> +      };
> +    };
> +  in
> +    self;

Using self here kinda makes things just more complicated.
