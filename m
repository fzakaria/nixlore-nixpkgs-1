From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Fri, 13 Jun 2025 15:46:12 +0000
Message-ID: <416459.rc2145392645@nixpkgs.nixlore.dev>
In-Reply-To: <416459.patch.ec9986a919dd@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev> <416459.patch.ec9986a919dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#discussion_r2145392645
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -186,6 +186,20 @@ with lib.maintainers;
>      shortName = "Categorization";
>    };
>  
> +  ci = {
> +    members = [
> +      azuwis

I'd like to get a 👍🏻 from all these folks, and I'd like to see @MattSturgeon on there if he'd join.

In particular, @azuwis and @zowoq are you still interested in being an active part of this in-tree GitHub actions-based CI?
