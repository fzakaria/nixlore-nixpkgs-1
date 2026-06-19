From: "xim" <xim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Fri, 19 Jun 2026 09:29:58 +0000
Message-ID: <314888.c4750312055@nixpkgs.nixlore.dev>
In-Reply-To: <314888@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888#issuecomment-4750312055
X-GitHub-Login: xim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made something akin to this that listens to an abstract UDS. That requires no root or anything, can run completely without special privileges. It also tries to distribute tokens somewhat fairly between users/builds. If anyone wants a peek, give me a shout and I can see it I find time to whip it into open-sourceable shape xD
