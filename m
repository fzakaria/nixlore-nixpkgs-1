From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Fri, 20 Jun 2025 23:01:32 +0000
Message-ID: <418219.c2993076131@nixpkgs.nixlore.dev>
In-Reply-To: <418219@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#issuecomment-2993076131
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, can you elaborate  why ```writeShellAplication``` should not be used while it is still part of the nixpkgs documention and neither ```patsh``` nore ```resholve``` are mentioned there?
At first glance ```patsh``` is even less common in nixpkgs than ```resholve```, additionally ```patsh``` seems even less maintained (last commit Feb 2025).
