From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added ory oathkeeper
Date: Fri, 05 Jul 2024 07:37:47 +0000
Message-ID: <324509.rc1666447053@nixpkgs.nixlore.dev>
In-Reply-To: <324509@nixpkgs.nixlore.dev>
References: <324509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324509#discussion_r1666447053
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -25,6 +25,8 @@
>  
>  - [Playerctld](https://github.com/altdesktop/playerctl), a daemon to track media player activity. Available as [services.playerctld](option.html#opt-services.playerctld).
>  
> +- [Oathkeeper](https://www.ory.sh/oathkeeper/), authenticate, authorize and mutate any incoming network traffic, using a Zero Trust / BeyondCorp security model

That's a package not a service. We usually don't add new packages to release notes, otherwise it will be too long
