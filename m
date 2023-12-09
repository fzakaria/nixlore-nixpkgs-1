From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sat, 09 Dec 2023 23:24:29 +0000
Message-ID: <273220.rc1421608343@nixpkgs.nixlore.dev>
In-Reply-To: <273220.patch.6498631cd995@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev> <273220.patch.6498631cd995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#discussion_r1421608343
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3,12 +3,12 @@
>      handle = {
>        # Required
>        name = "Your name";
> +      github = "GithubUsername";
> +      githubId = your-github-id;
>  
> -      # Optional, but at least one of email, matrix or githubId must be given
> +      # Optional.

Nit: no punctuation needed here
