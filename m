From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts add fa-IR (Persian)
Date: Thu, 09 Nov 2023 08:31:13 +0000
Message-ID: <264409.rc1387648274@nixpkgs.nixlore.dev>
In-Reply-To: <264409.patch.6d9d8456aec6@nixpkgs.nixlore.dev>
References: <264409@nixpkgs.nixlore.dev> <264409.patch.6d9d8456aec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264409#discussion_r1387648274
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12820,6 +12820,11 @@
>      github = "nitsky";
>      githubId = 492793;
>    };
> +  nix-julia = {

i think the `-` is ignored for sorting so `nix-julia` needs to come after `nixinator`
