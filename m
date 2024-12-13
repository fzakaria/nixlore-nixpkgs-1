From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] repomix: init at 0.2.6
Date: Fri, 13 Dec 2024 23:37:12 +0000
Message-ID: <365006.rc1884651478@nixpkgs.nixlore.dev>
In-Reply-To: <365006.patch.f3b4ae748dca@nixpkgs.nixlore.dev>
References: <365006@nixpkgs.nixlore.dev> <365006.patch.f3b4ae748dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365006#discussion_r1884651478
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22384,6 +22384,11 @@
>      github = "thilobillerbeck";
>      githubId = 7442383;
>    };
> +  thinnerthinker = {

changes to the maintainer file should be in a separate commit titled `thinnerthinker`. That commit should preceed the commit adding the package
