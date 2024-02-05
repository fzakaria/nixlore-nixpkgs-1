From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: Init at unstable-2023-10-31
Date: Mon, 05 Feb 2024 02:38:47 +0000
Message-ID: <264517.rc1477600827@nixpkgs.nixlore.dev>
In-Reply-To: <264517.patch.36cb7ec2ce77@nixpkgs.nixlore.dev>
References: <264517@nixpkgs.nixlore.dev> <264517.patch.36cb7ec2ce77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264517#discussion_r1477600827
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7643,6 +7643,12 @@
> [...]
>      name = "Souvik Sen";
>    };
> +  iogamaster = {
> +    email = "iogamastercode+nixpkgs@gmail.com";
> +    name = "IogaMaster";
> +    github = "iogamaster";
> +    githubId = 67164465;
> +  };

please make a *separate* commit with the message `maintainers: add iogamaster`
