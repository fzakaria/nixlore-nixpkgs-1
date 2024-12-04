From: "StayBlue" <StayBlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argon: init at 2.0.21
Date: Wed, 04 Dec 2024 10:43:09 +0000
Message-ID: <351091.rc1869193243@nixpkgs.nixlore.dev>
In-Reply-To: <351091.rc1869110650@nixpkgs.nixlore.dev>
References: <351091@nixpkgs.nixlore.dev> <351091.rc1869110650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351091#discussion_r1869193243
X-GitHub-Login: StayBlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argon/package.nix b/pkgs/by-name/ar/argon/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, rustPlatform

Thanks for catching that!
