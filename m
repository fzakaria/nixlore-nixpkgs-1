From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: 1.5.2 -> 1.8.0
Date: Sun, 19 May 2024 06:32:41 +0000
Message-ID: <302297.c2119120754@nixpkgs.nixlore.dev>
In-Reply-To: <302297@nixpkgs.nixlore.dev>
References: <302297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302297#issuecomment-2119120754
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Nixpkgs already has a solution for that, [nixpkgs-update](https://ryantm.github.io/nixpkgs-update/).
> 
> Thank you. I'll try it

@anatawa12 I was just perusing nixpkgs-update issues (for some reason) saw your issue https://github.com/nix-community/nixpkgs-update/issues/423 and I think you might have misunderstood what @bddvlpr meant. nixpkgs-update is [run as a bot](https://nix-community.org/update-bot/) that automatically updates packages (also check out [faq](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq)). You shouldn't have to use it directly via a Github action. edit: Hmm although [I suppose you could](https://nix-community.github.io/nixpkgs-update/interactive-updates/#interactive-updates)
