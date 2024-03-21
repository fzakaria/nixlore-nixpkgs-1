From: "EliseZeroTwo" <EliseZeroTwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sold: init at 0-unstable-2024-02-22
Date: Thu, 21 Mar 2024 15:53:57 +0000
Message-ID: <297741.rc1534189802@nixpkgs.nixlore.dev>
In-Reply-To: <297741.rc1534172596@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev> <297741.rc1534172596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741#discussion_r1534189802
X-GitHub-Login: EliseZeroTwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sold/package.nix b/pkgs/by-name/so/sold/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "A fork of mold, a faster drop-in replacement for existing Unix linkers, with support for iOS and MacOS";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/bluewhalesystems/sold";
> +    maintainers = with lib.maintainers; [ elise ];
> +    platforms = lib.platforms.all;

Thank you, I think I have resolved this, I placed what I feel would be the most appropriate binary there
