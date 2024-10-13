From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/team-list: establish the Darwin team
Date: Sun, 13 Oct 2024 03:11:26 +0000
Message-ID: <348183.rc1797975892@nixpkgs.nixlore.dev>
In-Reply-To: <348183.patch.3cbf89bf29d4@nixpkgs.nixlore.dev>
References: <348183@nixpkgs.nixlore.dev> <348183.patch.3cbf89bf29d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348183#discussion_r1797975892
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -197,9 +197,10 @@ with lib.maintainers;
>      members = [
>        reckenrode
>        toonn
> +      emily

A minor nitpick, but you should be at the top to preserve the order. (Otherwise, I wouldn’t have added myself first if I weren’t alphabetically ordering the members list.)
