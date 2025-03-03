From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixVersions.nix_2_26: Update and improve packaging
Date: Mon, 03 Mar 2025 14:31:22 +0000
Message-ID: <383508.rc1977617668@nixpkgs.nixlore.dev>
In-Reply-To: <383508@nixpkgs.nixlore.dev>
References: <383508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383508#discussion_r1977617668
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -801,9 +801,11 @@ with lib.maintainers;
> [...]
> -      eelco
> -      grahamc
> -      pierron
> +      roberth
> +      ericson2314
> +      mic92
> +      lovesegfault
> +      artturin

I assume @grahamc and @nbp are ok, as this team list was very out of date.

@edolstra I assumed you're ok to delegate this. Happy to re-add you if you like.

@Ericson2314 @Mic92 Ok to add you?

@lovesegfault @Artturin You've helped with updates in the recent `make`-based 
 / monolithic past. Would you like to continue to do so for the new packaging?
