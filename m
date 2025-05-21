From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 9.3.1 -> 9.3.2
Date: Wed, 21 May 2025 09:02:30 +0000
Message-ID: <408587.rc2099763571@nixpkgs.nixlore.dev>
In-Reply-To: <408587.rc2095022190@nixpkgs.nixlore.dev>
References: <408587@nixpkgs.nixlore.dev> <408587.rc2095022190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408587#discussion_r2099763571
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        lzcunt
>        phip1611
> +      prince213

Maintainer status doesn't let a contributor do much, except auto merging PRs by r-ryantm.

But of course, a package maintainer's opinion is generally more respected on the topic.

I don't see any problem with it. As long as the contributor is actively using and maintaining the package, it's all good.
