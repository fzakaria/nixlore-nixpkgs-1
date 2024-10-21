From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shfmt: 3.9.0 -> 3.10.0
Date: Mon, 21 Oct 2024 07:19:23 +0000
Message-ID: <350110.rc1808232226@nixpkgs.nixlore.dev>
In-Reply-To: <350110.rc1808050863@nixpkgs.nixlore.dev>
References: <350110@nixpkgs.nixlore.dev> <350110.rc1808050863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350110#discussion_r1808232226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/shfmt/default.nix b/pkgs/tools/text/shfmt/default.nix
> @@ -2,16 +2,16 @@
> [...]
>    pname = "shfmt";
> -  version = "3.9.0";
> +  version = "3.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "mvdan";
>      repo = "sh";
>      rev = "v${version}";

We should just do a treewide with this
