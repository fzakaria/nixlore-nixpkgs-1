From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sat, 09 Dec 2023 23:36:12 +0000
Message-ID: <273220.rc1421609283@nixpkgs.nixlore.dev>
In-Reply-To: <273220.rc1421608396@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev> <273220.rc1421608396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#discussion_r1421609283
X-GitHub-Login: RaitoBezarius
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

You can find it just below with multiple examples I believe.
