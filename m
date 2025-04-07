From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 07 Apr 2025 13:39:53 +0000
Message-ID: <375846.c2783382820@nixpkgs.nixlore.dev>
In-Reply-To: <375846@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#issuecomment-2783382820
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should delete the none file based password and secret options just to make sure no one is using the module insecurely. In the tests we could than use pkgs.writeText
> 
> I am having a hard time reviewing this because I don't know the software at all 😓

For now I would like to keep this ability.
Also thank you so much for your reviews.

> We can generate the file based on nix options. That should be a problem.
> Or am I missing a point here? That could certainly be the case.
> 

Also, I think that given the application, this is already the closest implementation I've made to what Nix seems capable of.
What I mean is that I tried to take a Nixway approach.
