From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages: get rid of uses of nose
Date: Fri, 26 Jul 2024 17:51:30 +0000
Message-ID: <326513.c2253218958@nixpkgs.nixlore.dev>
In-Reply-To: <326513@nixpkgs.nixlore.dev>
References: <326513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326513#issuecomment-2253218958
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It calculates the number of rebuilds to tag by checking which output paths change. The ofborg-eval action output lists all of them.

yes but it gets the number of changed hydraJobs (which requires editing the expression first), it doesn't query for reverse deps (afaik)
