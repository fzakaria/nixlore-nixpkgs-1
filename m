From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leftwm-theme: init at 0.1.2, leftwm-config: init at a9f2f21ece3a01d6c36610295ae3163644d3f99e
Date: Thu, 06 Jun 2024 15:10:50 +0000
Message-ID: <317279.rc1629729505@nixpkgs.nixlore.dev>
In-Reply-To: <317279.patch.25b59bafde97@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev> <317279.patch.25b59bafde97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279#discussion_r1629729505
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4975,6 +4975,12 @@
> [...]
>      name = "Demyan Rogozhin";
>    };
> +  denperidge = {
> +    email = "cat@denperidge.com";
> +    github = "denperidge";
> +    githubId = 27348469;
> +    name = "Cat";
> +  };

put it in a separate commit, `maintainers: add denperidge`
