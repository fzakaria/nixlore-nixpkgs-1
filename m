From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trayscale: restrict to linux platform
Date: Tue, 14 May 2024 10:40:33 +0000
Message-ID: <311622.rc1599793645@nixpkgs.nixlore.dev>
In-Reply-To: <311622.patch.b03b5dcd8efa@nixpkgs.nixlore.dev>
References: <311622@nixpkgs.nixlore.dev> <311622.patch.b03b5dcd8efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311622#discussion_r1599793645
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/trayscale/default.nix b/pkgs/applications/networking/trayscale/default.nix
> @@ -2,6 +2,7 @@
>  , buildGoModule
>  , fetchFromGitHub
>  , pkg-config
> +, platforms

That... works? I'm surprised. It's usually accessed via `lib.platforms`.
