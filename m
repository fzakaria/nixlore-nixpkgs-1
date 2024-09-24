From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP gollama: init at v1.0.0
Date: Tue, 24 Sep 2024 18:15:42 +0000
Message-ID: <344252.rc1773815783@nixpkgs.nixlore.dev>
In-Reply-To: <344252.patch.e6292e5deafc@nixpkgs.nixlore.dev>
References: <344252@nixpkgs.nixlore.dev> <344252.patch.e6292e5deafc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344252#discussion_r1773815783
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8564,6 +8564,13 @@
>      githubId = 17255815;
>      name = "hulr";
>    };
> +  humaidq = {

Thanks for the PR! Could you split this into two commits, one to add yourself as a maintainer and the second to add the package?

As for namespacing, I'll leave that up to someone more experienced to answer.
