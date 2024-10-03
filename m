From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcursor-pro: init at 2.0.2
Date: Thu, 03 Oct 2024 08:00:34 +0000
Message-ID: <335188.rc1785796676@nixpkgs.nixlore.dev>
In-Reply-To: <335188.rc1720247624@nixpkgs.nixlore.dev>
References: <335188@nixpkgs.nixlore.dev> <335188.rc1720247624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335188#discussion_r1785796676
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11283,6 +11283,12 @@
>      github = "lachrymaLF";
>      githubId = 13716477;
>    };
> +  lactose = {

You can definitely pick *whatever* name you want, but this just creates more confusion when GitHub username != Maintainer list name.

When someone wants to ping you, they'd have to go through the long and very long maintainers list to get your actual username. And use that to @ you.
