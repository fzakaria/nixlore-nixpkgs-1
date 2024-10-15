From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: 9.5.10 -> 9.5.11 [move to by-name]
Date: Tue, 15 Oct 2024 17:13:49 +0000
Message-ID: <348709.rc1801610464@nixpkgs.nixlore.dev>
In-Reply-To: <348709.rc1801396816@nixpkgs.nixlore.dev>
References: <348709@nixpkgs.nixlore.dev> <348709.rc1801396816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348709#discussion_r1801610464
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matterircd/package.nix b/pkgs/by-name/ma/matterircd/package.nix
> @@ -20,6 +20,6 @@ buildGoModule rec {
>      mainProgram = "matterircd";
>      homepage = "https://github.com/42wim/matterircd";
>      license = licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with meta; [ numinit ];

D'oh. :-)
