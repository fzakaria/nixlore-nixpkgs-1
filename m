From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 14:25:15 +0000
Message-ID: <277394.rc1438277165@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437950555@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437950555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1438277165
X-GitHub-Login: natsukium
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

Just take a look at some of the r-ryantm PR out there, and you'll soon realize we don't need it.
