From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gnupg: fix prompt handling
Date: Mon, 09 Sep 2024 10:53:05 +0000
Message-ID: <340738.c2337789392@nixpkgs.nixlore.dev>
In-Reply-To: <340738@nixpkgs.nixlore.dev>
References: <340738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340738#issuecomment-2337789392
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

> add timeouts in all "wait_" parts, so they do not use default 900 (15 minutes)

I'm not sure it's a good idea: maybe 15m is too much, but hydra builders are sometimes so overloaded that taking several minutes to generate a key isn't so far fetched.
