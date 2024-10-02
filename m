From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ofborg `passthru.tests` nixos tests with Darwin workaround should be reworked once underlying issue is fixed
Date: Wed, 02 Oct 2024 03:53:02 +0000
Message-ID: <345825.c2387575257@nixpkgs.nixlore.dev>
In-Reply-To: <345825@nixpkgs.nixlore.dev>
References: <345825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345825#issuecomment-2387575257
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this a bit more, it seems possible to me that it isn't _all_ nixos tests that fail on Darwin but rather specific ones that rely on derivations that only support Linux. That's just a guess, but it occurred to me I may have overstated things by saying that nixos tests are failing on Darwin as a blanket statement.
