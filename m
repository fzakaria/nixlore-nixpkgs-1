From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmq: init at 1.4.4
Date: Mon, 07 Oct 2024 23:31:31 +0000
Message-ID: <346486.rc1791001424@nixpkgs.nixlore.dev>
In-Reply-To: <346486.patch.87f7f9870c5a@nixpkgs.nixlore.dev>
References: <346486@nixpkgs.nixlore.dev> <346486.patch.87f7f9870c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346486#discussion_r1791001424
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -20711,6 +20711,12 @@
> [...]
>      name = "Yuki Takagi";
>    };
> +  takeda = {
> +    name = "Derek Kuliński";
> +    email = "d@kulinski.us";
> +    github = "takeda";
> +    githubId = 411978;
> +  };

This should be a seperate commit: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
