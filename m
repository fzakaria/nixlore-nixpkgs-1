From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] deck: migrate to pkgs/by-name, 1.39.6 -> 1.40.1
Date: Tue, 24 Sep 2024 08:19:13 +0000
Message-ID: <344159.rc1772883579@nixpkgs.nixlore.dev>
In-Reply-To: <344159.r2324488175@nixpkgs.nixlore.dev>
References: <344159@nixpkgs.nixlore.dev> <344159.r2324488175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344159#discussion_r1772883579
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
> @@ -36,4 +36,4 @@ buildGoModule rec {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ liyangau ];
>    };
> -}
> +}

There should be an empty line. Does your editor read [.editorconfig](https://github.com/NixOS/nixpkgs/blob/master/.editorconfig)?
