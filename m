From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Mon, 27 May 2024 21:04:38 +0000
Message-ID: <315139.rc1616388607@nixpkgs.nixlore.dev>
In-Reply-To: <315139.patch.7cd4c3d0de0a@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.patch.7cd4c3d0de0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1616388607
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5532,6 +5532,11 @@
>        fingerprint = "62BC E2BD 49DF ECC7 35C7  E153 875F 2BCF 163F 1B29";
>      }];
>    };
> +  dseelp = {
> +    name = "dsee";
> +    github = "DSeeLP";
> +    githubId = "46624152";

I didn’t catch that earlier, the githubId must be an integer.
