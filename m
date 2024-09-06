From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantalaimon: fix startup
Date: Fri, 06 Sep 2024 18:33:38 +0000
Message-ID: <339611.rc1747559747@nixpkgs.nixlore.dev>
In-Reply-To: <339611.rc1744665614@nixpkgs.nixlore.dev>
References: <339611@nixpkgs.nixlore.dev> <339611.rc1744665614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339611#discussion_r1747559747
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -5,6 +5,7 @@
>  , installShellFiles
>  , nixosTests
>  , enableDbusUi ? true
> +, wrapGAppsHook

oh that's  why ci was failing! thank you!
