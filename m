From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Mon, 27 Nov 2023 09:23:16 +0000
Message-ID: <270250.rc1405868745@nixpkgs.nixlore.dev>
In-Reply-To: <270250.patch.183f87466de7@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.patch.183f87466de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1405868745
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10746,6 +10746,12 @@
> [...]
>      }];
>    };
> +  lukas-heiligenbrunner = {
> +    email = "lukas.heiligenbrunner@gmail.com";
> +    github = "lukas-heiligenbrunner";
> +    githubId = 30468956;
> +    name = "Lukas Heiligenbrunner";
> +  };

This part needs to go into a separate commit with the message `maintainers: add lukas-heiligenbrunner`
