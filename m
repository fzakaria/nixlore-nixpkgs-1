From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Fri, 12 Apr 2024 03:18:56 +0000
Message-ID: <268378.rc1561966922@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1500541587@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1500541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1561966922
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix

It's been a minute since my update, but I am putting the changes through their paces.

The current version supports declarative downloading of the model types - I wrote a lot of custom code before I came across `linkFarm` (which I couldn't find on initial searches).  I need to try incorporating that to reduce re-written code.

I ran into some challenges with needing a bearer token for some assets I was using, but _I think_ that's mostly solved now.  Unfortunately there's nothing to really apply to this - I adopted agenix-rekey and needed to spend some time ramping up on that.

I've addressed some of the easier changes requested here.  I think I'm getting close to being able to check up on the contributing docs, do some `nix-fmt` stuff (I assume it's desired), and see if I can start putting my changes in this branch.  My [dotfiles](https://github.com/loganbarnett/dotfiles) remains where the work exists, with the above files serving as most of the things needed to get going, if anyone is feeling so adventurous.
