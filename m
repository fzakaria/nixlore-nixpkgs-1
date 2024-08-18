From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Sun, 18 Aug 2024 15:47:55 +0000
Message-ID: <324018.rc1721006776@nixpkgs.nixlore.dev>
In-Reply-To: <324018@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1721006776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gepetto-viewer-corba/default.nix b/pkgs/development/python-modules/gepetto-viewer-corba/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    python3Packages.boost
> +    python3Packages.omniorbpy
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    homepage = "https://github.com/gepetto/gepetto-viewer-corba";

Missing description
