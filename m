From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add mikecm
Date: Mon, 13 Nov 2023 20:20:53 +0000
Message-ID: <267264.rc1391659146@nixpkgs.nixlore.dev>
In-Reply-To: <267264.rc1391583656@nixpkgs.nixlore.dev>
References: <267264@nixpkgs.nixlore.dev> <267264.rc1391583656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267264#discussion_r1391659146
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11707,6 +11707,12 @@
>      github = "mihnea-s";
>      githubId = 43088426;
>      name = "Mihnea Stoian";
> +  };
> +    mikecm = {

I usually do `git rebase -i master` and change "pick" lines to "squash" lines.
