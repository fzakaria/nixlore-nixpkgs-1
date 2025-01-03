From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub-arch1t3cht: init at feature_12
Date: Fri, 03 Jan 2025 00:45:27 +0000
Message-ID: <370431.c2568565290@nixpkgs.nixlore.dev>
In-Reply-To: <370431@nixpkgs.nixlore.dev>
References: <370431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370431#issuecomment-2568565290
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems best to just stick with one version of Aegisub for now, I think; I’d especially not want to see the expression forked like this.

I personally believe that we should just use arch1t3cht’s for now, since I don’t think the TypesettingTools version yet offers any compelling advantage over it; probably around 3.5.0 it would make sense to think about moving over as they integrate some of the feature work. But I think even just having the TypesettingTools version alone is preferable to having two separate packages.
