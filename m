From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sat, 09 Dec 2023 23:49:47 +0000
Message-ID: <273220.rc1421610340@nixpkgs.nixlore.dev>
In-Reply-To: <273220.rc1421608396@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev> <273220.rc1421608396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#discussion_r1421610340
X-GitHub-Login: zeuner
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

We already have documentation on why it may be preferable for some to add GitHub data: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L29

This documentation could be extended if there are more benefits to expected when adopting GitHub, like the security tracker you mentioned. This allows contributors to make an informed decision on whether this outweighs the downsides.

I see no point in adding more mandatory fields. It's risky in the first place to put personal data on storage that is meant to be immutable. So, any means to keep it to a minimum should be considered.
