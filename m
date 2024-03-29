From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rmsb: fixed build
Date: Fri, 29 Mar 2024 18:23:46 +0000
Message-ID: <299975.c2027576201@nixpkgs.nixlore.dev>
In-Reply-To: <299975@nixpkgs.nixlore.dev>
References: <299975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299975#issuecomment-2027576201
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they added rstantools to LinkingTo, then it would end up in the available packages, making your solution equivalent to an upstream fix. Whether rstantools available is good or bad depends on who you ask, I guess
