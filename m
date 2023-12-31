From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sun, 31 Dec 2023 22:53:26 +0000
Message-ID: <277661.rc1438937058@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1438876524@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1438876524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1438937058
X-GitHub-Login: appsforartists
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

I check GitHub more reliably than I check my email. 🙃 

The comment at the top of `maintainers-list.nix` says `githubId` is an acceptable form of communication.  Is that out of date?
