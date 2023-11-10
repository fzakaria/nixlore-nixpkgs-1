From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-judge: init at 1.8.0
Date: Fri, 10 Nov 2023 18:21:34 +0000
Message-ID: <266576.rc1389733582@nixpkgs.nixlore.dev>
In-Reply-To: <266576.patch.6adf29e69a6c@nixpkgs.nixlore.dev>
References: <266576@nixpkgs.nixlore.dev> <266576.patch.6adf29e69a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266576#discussion_r1389733582
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3692,6 +3692,12 @@
> [...]
>      name = "Matías Lang";
>    };
> +  criyle = {
> +    email = "i+nixos@goj.ac";
> +    name = "Yang Gao";
> +    githubId = 6821729;
> +    github = "criyle";
> +  };

Adding yourself to maintainers needs to be a separate commit; `maintainers: add criyle`
