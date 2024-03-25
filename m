From: "Rusted-Silver" <Rusted-Silver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.ollama: init at 0.5.0
Date: Mon, 25 Mar 2024 21:38:19 +0000
Message-ID: <298676.rc1538269304@nixpkgs.nixlore.dev>
In-Reply-To: <298676.rc1538259818@nixpkgs.nixlore.dev>
References: <298676@nixpkgs.nixlore.dev> <298676.rc1538259818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298676#discussion_r1538269304
X-GitHub-Login: Rusted-Silver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -34375,7 +34375,7 @@ let
>        version = "2.5.2";
>        src = fetchurl {
>          url = "https://registry.npmjs.org/jsesc/-/jsesc-2.5.2.tgz";
> -        sha512 = "OYu7XEzjkCQ3C5Ps3QIZsQfNpqoJyZZA99wd9aWd05NCtC5pWOkShK2mkL6HXQR6/Cy2lbNdPlZBpuQHXE63gA==";
> +        sha512 = /OYu7XEzjkCQ3C5Ps3QIZsQfNpqoJyZZA99wd9aWd05NCtC5pWOkShK2mkL6HXQR6/Cy2lbNdPlZBpuQHXE63gA==";

that's why i want to run the autogenerate instead, my sleepy head is not great to make manual changes
