From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbfc-linux: init at 0.1.15
Date: Sun, 17 Mar 2024 14:06:36 +0000
Message-ID: <296199.rc1527520446@nixpkgs.nixlore.dev>
In-Reply-To: <296199.patch.121ad0d11529@nixpkgs.nixlore.dev>
References: <296199@nixpkgs.nixlore.dev> <296199.patch.121ad0d11529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296199#discussion_r1527520446
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3272,12 +3272,19 @@
> [...]
> +  };
>    centromere = {
>      email = "nix@centromere.net";
>      github = "centromere";
>      githubId = 543423;
>      name = "Alex Wied";
>    };
> +

Please don't add these line as it is just noise.
