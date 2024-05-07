From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gate: init at 0.36.7
Date: Tue, 07 May 2024 15:20:36 +0000
Message-ID: <309073.rc1592673898@nixpkgs.nixlore.dev>
In-Reply-To: <309073.patch.822aa259b4f9@nixpkgs.nixlore.dev>
References: <309073@nixpkgs.nixlore.dev> <309073.patch.822aa259b4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309073#discussion_r1592673898
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -21908,6 +21908,11 @@
>      githubId = 474343;
>      name = "Xavier Zwirtz";
>    };
> +  XBagon = {
> +    name = "XBagon";
> +    github = "XBagon";
> +    githubId = 1523292;

Recommend to add an email, unless you really have some reasons to avoid that
