From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox-studio: init at 0.681.0.6810806
Date: Fri, 05 Jun 2026 17:20:11 +0000
Message-ID: <424118.c4633853904@nixpkgs.nixlore.dev>
In-Reply-To: <424118@nixpkgs.nixlore.dev>
References: <424118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424118#issuecomment-4633853904
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly makes the hash not reproducible? It's been a pretty long time, I just got my fork set up on my machine again and without changing anything it builds just fine for me.
> 
> Also, I should say that considering it has been a while since I worked on this initially, I'm not really interested in maintaining this package anymore and I'd like someone else to take the role of maintainer if that's possible. I can at least help push this pull request through if that's needed from me but I'd like to remove my name from `meta.maintainers`.

The hash changes between when they upload a new version of roblox-studio, so you have to re-compute the hashes which makes the hashes not reproducible. The hash should not re-compute which is the case right now in this pr.
