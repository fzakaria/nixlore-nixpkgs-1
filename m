From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-zsh: fix build with gcc14
Date: Sat, 28 Dec 2024 08:48:36 +0000
Message-ID: <368738.rc1898875622@nixpkgs.nixlore.dev>
In-Reply-To: <368738.patch.ea15e6b91708@nixpkgs.nixlore.dev>
References: <368738@nixpkgs.nixlore.dev> <368738.patch.ea15e6b91708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368738#discussion_r1898875622
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-fzf-tab/package.nix b/pkgs/by-name/zs/zsh-fzf-tab/package.nix
> @@ -93,7 +97,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/Aloxaf/fzf-tab";
>      description = "Replace zsh's default completion selection menu with fzf!";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ vonfry ];

It's not very nice to remove maintainers from the list without their permission! Please add @Vonfry back.
