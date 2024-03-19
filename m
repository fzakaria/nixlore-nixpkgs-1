From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vidmerger : init at 0.3.2
Date: Tue, 19 Mar 2024 07:49:08 +0000
Message-ID: <296636.rc1529879372@nixpkgs.nixlore.dev>
In-Reply-To: <296636.patch.a64fe1f98749@nixpkgs.nixlore.dev>
References: <296636@nixpkgs.nixlore.dev> <296636.patch.a64fe1f98749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296636#discussion_r1529879372
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2948,6 +2948,12 @@
> [...]
>      name = "Brian Choy";
>    };
> +  ByteSudoer = {
> +    email = "bytesudoer@gmail.com";
> +    github = "bytesudoer";
> +    githubId = 88513682;
> +    name = "ByteSudoer";
> +  };

This needs to be a separate commit; `maintainers: add ByteSudoer`
