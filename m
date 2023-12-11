From: "crazazy" <crazazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Mon, 11 Dec 2023 12:08:57 +0000
Message-ID: <273509.c1849951497@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-1849951497
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Firefox ESR, from what I've been told, no longer supports unsigned/sideloaded add-ons, thus Nixpkgs' current behavior is correct. (And this change in behavior was intentional.)

wouldn't the correct behavior be that the attributes are there, but they are set to the proper values? so for firefox-esr-unwrapped I'd assume that would be `browser.allowAddonSideload = false` and (possibly) `browser.requireSigning = false`
