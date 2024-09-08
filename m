From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma: add qtbase by default
Date: Sun, 08 Sep 2024 04:29:40 +0000
Message-ID: <340381.c2336542089@nixpkgs.nixlore.dev>
In-Reply-To: <340381@nixpkgs.nixlore.dev>
References: <340381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340381#issuecomment-2336542089
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's intentional, it's going to fall through to the generic path if it doesn't find qtpaths, as it should.
