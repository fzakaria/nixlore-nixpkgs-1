From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: add bdd as maintainer
Date: Fri, 10 Nov 2023 02:53:58 +0000
Message-ID: <266566.rc1388816170@nixpkgs.nixlore.dev>
In-Reply-To: <266566.r1723860075@nixpkgs.nixlore.dev>
References: <266566@nixpkgs.nixlore.dev> <266566.r1723860075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266566#discussion_r1388816170
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2122,6 +2122,7 @@
>      email = "bdd@mindcast.org";
>      github = "bdd";
>      githubId = 11135;
> +    matrix = "@bdd:mozilla.org";

Put this in a separated commit
