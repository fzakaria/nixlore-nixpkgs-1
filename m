From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove with lib Part 2
Date: Tue, 03 Jun 2025 13:54:16 +0000
Message-ID: <413589.rc2123902168@nixpkgs.nixlore.dev>
In-Reply-To: <413589.rc2123891983@nixpkgs.nixlore.dev>
References: <413589@nixpkgs.nixlore.dev> <413589.rc2123891983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413589#discussion_r2123902168
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
> @@ -220,16 +220,16 @@ stdenv.mkDerivation {
> [...]
> -    maintainers = [
> -      maintainers.sternenseemann
> -      maintainers.abbe
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      lib.maintainers.sternenseemann
> +      lib.maintainers.abbe
>      ];

Hi,

Yep i can address that in other commit.
Have see this package.

Best Regards
