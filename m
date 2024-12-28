From: "diredocks" <diredocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-zsh: fix build with gcc14
Date: Sat, 28 Dec 2024 09:02:54 +0000
Message-ID: <368738.rc1898877464@nixpkgs.nixlore.dev>
In-Reply-To: <368738.rc1898875622@nixpkgs.nixlore.dev>
References: <368738@nixpkgs.nixlore.dev> <368738.rc1898875622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368738#discussion_r1898877464
X-GitHub-Login: diredocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-fzf-tab/package.nix b/pkgs/by-name/zs/zsh-fzf-tab/package.nix
> @@ -93,7 +97,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/Aloxaf/fzf-tab";
>      description = "Replace zsh's default completion selection menu with fzf!";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ vonfry ];

We got in touch in a Telegram group, he told me he'll no longer use this package after switching to fish, and asked me to remove him from maintainers.
