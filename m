From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sun, 31 Dec 2023 12:30:20 +0000
Message-ID: <277661.rc1438876524@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1438876524
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1360,6 +1360,11 @@
>        fingerprint = "BF8B F725 DA30 E53E 7F11  4ED8 AAA5 0652 F047 9205";
>      }];
>    };
> +  appsforartists = {
> +    github = "appsforartists";
> +    githubId = 926648;
> +    name = "Brenton Simpson";
> +  };

please also add some way of contacting you, so email or matrix. 
Adding you as a maintainer should also be split in to it's own commit called `maintainers: add appsforartists` since nixpkgs tries to have a atomic git commit history.
