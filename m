From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Sun, 10 Mar 2024 15:32:49 +0000
Message-ID: <291176.rc1518881425@nixpkgs.nixlore.dev>
In-Reply-To: <291176.patch.a457d05aaa87@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.patch.a457d05aaa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1518881425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +      changelog = "https://github.com/dvershinin/lastversion/blob/master/CHANGELOG.md";
> +      license = licenses.bsd2;
> +      maintainers = with maintainers; [ ShamrockLee ];
> +      mainProgram = "lastversion";
> +    };
> +  };
> +in
> +self

Why? `self` is not self-referenced in the whole file.
Indeed you are even using `rec`!
