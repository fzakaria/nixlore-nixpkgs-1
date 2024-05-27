From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shoutrrr: init at 0.8.0
Date: Mon, 27 May 2024 09:03:24 +0000
Message-ID: <315038.rc1615740535@nixpkgs.nixlore.dev>
In-Reply-To: <315038.patch.d5a3e9d2df8c@nixpkgs.nixlore.dev>
References: <315038@nixpkgs.nixlore.dev> <315038.patch.d5a3e9d2df8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315038#discussion_r1615740535
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/shoutrrr/default.nix b/pkgs/applications/misc/shoutrrr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-+LDA3Q6OSxHwKYoO5gtNUryB9EbLe2jJtUbLXnA2Lug=";
> +
> +  meta = with lib; {
> +    description = "Notification library for gophers and their furry friends.";
> +    homepage = "https://github.com/containrrr/shoutrrr";
> +    maintainers = with maintainers; [ ];

You should add yourself to [./maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). 
Also read https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
