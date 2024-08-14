From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 14 Aug 2024 00:05:08 +0000
Message-ID: <323927.rc1716128682@nixpkgs.nixlore.dev>
In-Reply-To: <323927.rc1715984222@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.rc1715984222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1716128682
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -0,0 +1,109 @@
> +{
> +  lib,
> +  stdenv,
> +  python311,

It's because of tensorflow. See https://github.com/NixOS/nixpkgs/pull/323927#issuecomment-2270345032
