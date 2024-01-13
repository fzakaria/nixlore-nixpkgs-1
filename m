From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmtiles: init at 1.12.0
Date: Sat, 13 Jan 2024 10:55:48 +0000
Message-ID: <279791.rc1451451677@nixpkgs.nixlore.dev>
In-Reply-To: <279791.rc1451447248@nixpkgs.nixlore.dev>
References: <279791@nixpkgs.nixlore.dev> <279791.rc1451447248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279791#discussion_r1451451677
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18338,6 +18338,15 @@
>        fingerprint = "D2A2 F0A1 E7A8 5E6F B711  DEE5 63A4 4817 A52E AB7B";
>      }];
>    };
> +  theaninova = {

ok, I've learned something new ! maintainers/scripts/check-maintainers-sorted.nix removes `-` and `_` so `thean` comes before `the-ar`
