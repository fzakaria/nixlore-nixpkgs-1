From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/less: add lessopen=null default changelog entry to 25.05
Date: Mon, 23 Dec 2024 20:31:00 +0000
Message-ID: <367737.rc1896101636@nixpkgs.nixlore.dev>
In-Reply-To: <367737.rc1896093016@nixpkgs.nixlore.dev>
References: <367737@nixpkgs.nixlore.dev> <367737.rc1896093016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367737#discussion_r1896101636
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -119,6 +119,8 @@
>  
>  - `linuxPackages.nvidiaPackages.dc_520` has been removed since it is marked broken and there are better newer alternatives.
>  
> +- `programs.less.lessopen` set default preprocessor to null.

Thanks @FliegendeWurst, Ive incorporated that into the commit
