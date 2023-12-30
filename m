From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Sat, 30 Dec 2023 00:29:18 +0000
Message-ID: <277394.rc1438447809@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437950555@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437950555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1438447809
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/naked/default.nix b/pkgs/development/python-modules/naked/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  nativeCheckInputs = [ unittestCheckHook nodejs ruby ];
> +
> +  passthru.updateScript = nix-update-script {};
> +

removed those lines from the packages
