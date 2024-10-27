From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cider-2: init at 2.5.0
Date: Sun, 27 Oct 2024 06:13:47 +0000
Message-ID: <347363.rc1817990292@nixpkgs.nixlore.dev>
In-Reply-To: <347363.patch.8ea5ef8eb5f7@nixpkgs.nixlore.dev>
References: <347363@nixpkgs.nixlore.dev> <347363.patch.8ea5ef8eb5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347363#discussion_r1817990292
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3302,9 +3302,7 @@
>      github = "cageyv";
>      githubId = 51059484;
>      name = "Vladmir Samoylov";
> -    keys = [
> -      { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; }
> -    ];
> +    keys = [ { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; } ];

Please don't apply format to this file
