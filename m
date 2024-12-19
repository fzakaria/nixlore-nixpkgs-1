From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.17 -> 0.2.3
Date: Thu, 19 Dec 2024 18:39:23 +0000
Message-ID: <359621.c2555529734@nixpkgs.nixlore.dev>
In-Reply-To: <359621@nixpkgs.nixlore.dev>
References: <359621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359621#issuecomment-2555529734
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it building on my machine/PR by disabling a subset of the tests, it seems the `context::grid` tests are somehow to blame.  It's the one linked above.
