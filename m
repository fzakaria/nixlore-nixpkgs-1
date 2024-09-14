From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: lowercase symbolic link
Date: Sat, 14 Sep 2024 21:05:47 +0000
Message-ID: <341694.rc1759819911@nixpkgs.nixlore.dev>
In-Reply-To: <341694.patch.074fd2032c1a@nixpkgs.nixlore.dev>
References: <341694@nixpkgs.nixlore.dev> <341694.patch.074fd2032c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341694#discussion_r1759819911
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -4,6 +4,8 @@
>  , gtk2
>  , gtk3
>  , lib
> +, makeWrapper

Unused
