From: "Liam-Weitzel" <Liam-Weitzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maplestory-cursor: init at 1.0.0
Date: Sat, 12 Jul 2025 20:23:53 +0000
Message-ID: <424590.c3066021069@nixpkgs.nixlore.dev>
In-Reply-To: <424590@nixpkgs.nixlore.dev>
References: <424590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424590#issuecomment-3066021069
X-GitHub-Login: Liam-Weitzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good job addressing issues.
> 
> As I mentioned in #423912,
> 
> I still want to note that this package may not have sufficient relevance.
> 
> [Before adding a new package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package)
> 
> > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.
> 
> Checkout [NUR](https://github.com/nix-community/NUR) for personal packages

Hi, yes, apologies for making a new PR. I usually work collaboratively on gitlab. That is a valid concern and honestly I don't know if more than 5 people will use this. The parent package 'banana-cursor' has had some success (281 stars), and this plugin builds on top of it, so it's fair to say the audience is quite small. I submitted it here because it seemed like a natural extension of what's already in nixpkgs & i'd hoped others would appreciate it. But I totally understand if it doesn't meet the bar for inclusion.
