From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpfeeds: init at 3.1.0
Date: Tue, 12 Mar 2024 08:50:08 +0000
Message-ID: <294581.rc1521071812@nixpkgs.nixlore.dev>
In-Reply-To: <294581.patch.5d39c18634f5@nixpkgs.nixlore.dev>
References: <294581@nixpkgs.nixlore.dev> <294581.patch.5d39c18634f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294581#discussion_r1521071812
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15784,6 +15784,11 @@
>      githubId = 5636;
>      name = "Steve Purcell";
>    };
> +  purefns = {

Please split into 2 commits:
* maintainers: add purefns
* hpfeeds: init at 3.1.0
