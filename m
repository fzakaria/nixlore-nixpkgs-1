From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.boto: mark as broken
Date: Fri, 20 Sep 2024 01:46:53 +0000
Message-ID: <342395.c2362545887@nixpkgs.nixlore.dev>
In-Reply-To: <342395@nixpkgs.nixlore.dev>
References: <342395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342395#issuecomment-2362545887
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it only breaks `nixops-aws`. Maybe that’s fine and we can just remove this package entirely? I’m not really clear on if anyone is using it.

cc @roberth who seems to have done the most work on it recently
