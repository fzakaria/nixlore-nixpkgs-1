From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Fri, 15 Nov 2024 11:56:45 +0000
Message-ID: <352976.c2478657159@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#issuecomment-2478657159
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also re-target it to the `master` branch if the number of rebuilds are low enough.

I guess we could, but I think it's not urgent and we can just as well merge it into staging as well. So I'd keep it here.

@emilazy this should be good to go.
