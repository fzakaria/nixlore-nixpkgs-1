From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Fri, 20 Sep 2024 07:30:19 +0000
Message-ID: <341279.rc1768124119@nixpkgs.nixlore.dev>
In-Reply-To: <341279.patch.d073ded13384@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.patch.d073ded13384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1768124119
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3422,6 +3422,10 @@
>      githubId = 5241813;
>      name = "Carter Sande";
>    };
> +  casaca = {
> +    name = "J McNutt";
> +    email = "jmacasac@hotmail.com";

This won't work nowadays. You won't get pinged when there's someone opening issues or PRs. Please add github and githubId
