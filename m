From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Brother mfcj880dw driver
Date: Mon, 26 Feb 2024 16:11:44 +0000
Message-ID: <279265.rc1502923384@nixpkgs.nixlore.dev>
In-Reply-To: <279265.patch.5c74739ab5d5@nixpkgs.nixlore.dev>
References: <279265@nixpkgs.nixlore.dev> <279265.patch.5c74739ab5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279265#discussion_r1502923384
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -203,6 +203,15 @@
> [...]
> +    email = "6543@obermui.de";
> +    github = "6543";
> +    githubId = 24977596;
> +    name = "6543";
> +    keys = [{
> +      fingerprint = "8722 B61D 7234 1082 553B  201C B8BE 6D61 0E61 C862";
> +    }];
> +  };

Should be in a separate commit https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

and squash the moving to `by-name`

and please apply the same cleanups I'm doing in https://github.com/NixOS/nixpkgs/pull/291609
