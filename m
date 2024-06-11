From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tuya-device-sharing-sdk: 0.2.0 -> 0.1.9
Date: Tue, 11 Jun 2024 17:01:30 +0000
Message-ID: <319093.c2161230149@nixpkgs.nixlore.dev>
In-Reply-To: <319093@nixpkgs.nixlore.dev>
References: <319093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319093#issuecomment-2161230149
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since @aciceri mentioned that he is out-of-office, I would assign the PR to @mweinelt

I've run `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 319093"` successfully, but it doesn't look like it's able to recognise that this library is used as a dependency in an official Home Assistant component. To me it seems that official Home Assistant components actually lack proper dependency handling compared to the custom Home Assistant components!?

I've also integrated my branch as nixpkgs-unstable into my flake. I'm not using the Tuya component, but everything builds as expected, there are no errors in Home Assistant and the integration also starts up without errors.
