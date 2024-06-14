From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Fri, 14 Jun 2024 14:00:06 +0000
Message-ID: <319759.c2168116150@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#issuecomment-2168116150
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The switch at the bottom of the `has_lib` file uses the same function for Cairo and giflib, the former of which we do want it to build against, so that's a consideration as well.

I'd only patch out the part that searches in system paths, it should still be able to find jpeg and rsvg, looking at the above ldconfig check.

But your solution is a nice one liner so I'll try using that, thanks :)
