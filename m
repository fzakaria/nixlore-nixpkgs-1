From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Sat, 18 May 2024 12:53:40 +0000
Message-ID: <312413.rc1605786264@nixpkgs.nixlore.dev>
In-Reply-To: <312413.rc1605761788@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.rc1605761788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1605786264
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python312Packages,

there’s no `typing-extensions` in `python3Packages` yet
I find it in `python311Packages` and `python312Packages`
