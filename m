From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gersemi: init at 0.15.1
Date: Mon, 19 Aug 2024 13:50:22 +0000
Message-ID: <334747.rc1721826926@nixpkgs.nixlore.dev>
In-Reply-To: <334747.patch.396211acc0c7@nixpkgs.nixlore.dev>
References: <334747@nixpkgs.nixlore.dev> <334747.patch.396211acc0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334747#discussion_r1721826926
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22352,6 +22352,11 @@
>      githubId = 529003;
>      name = "Christine Dodrill";
>    };
> +  xeals = {

1. It lacks `name` attribute.
2. Optionally, include an e-mail.
