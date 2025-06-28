From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caldav: 1.6.0 -> 2.0.1
Date: Sat, 28 Jun 2025 01:26:49 +0000
Message-ID: <419455.c3014802803@nixpkgs.nixlore.dev>
In-Reply-To: <419455@nixpkgs.nixlore.dev>
References: <419455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419455#issuecomment-3014802803
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks at least

* [ ] `home-assistant.tests.components.caldav`
* [ ] `nixosTests.radicale` https://github.com/tobixen/calendar-cli/issues/111
