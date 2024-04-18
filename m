From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myxer: init at 1.3.0
Date: Thu, 18 Apr 2024 11:01:49 +0000
Message-ID: <304576.rc1570494188@nixpkgs.nixlore.dev>
In-Reply-To: <304576.patch.d947abe783a7@nixpkgs.nixlore.dev>
References: <304576@nixpkgs.nixlore.dev> <304576.patch.d947abe783a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304576#discussion_r1570494188
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17331,6 +17331,11 @@
>      githubId = 19433256;
>      name = "Radoslaw Sniezek";
>    };
> +  rster2002 = {
> +    name = "Bjørn";
> +    github = "rster2002";
> +    githubId = 26026518;

Last question, are you sure you don't add an email address here? It will possibly become a standard in the future (https://github.com/NixOS/rfcs/pull/167), mainly to make it possible to contact with you when your account isn't available.
