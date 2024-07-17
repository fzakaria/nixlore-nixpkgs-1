From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: 5.3.0 -> 5.4.0
Date: Wed, 17 Jul 2024 21:06:28 +0000
Message-ID: <327769.c2234292022@nixpkgs.nixlore.dev>
In-Reply-To: <327769@nixpkgs.nixlore.dev>
References: <327769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327769#issuecomment-2234292022
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping the package versions helped out somewhat; it got `r7rs` to build, and now, out of the 26 broken packages, six are failing:

```
chickenPackages_5.chickenEggs.dbus:  failed to build
chickenPackages_5.chickenEggs.math:  failed to build
chickenPackages_5.chickenEggs.socket:  failed to build
chickenPackages_5.chickenEggs.spiffy-cgi-handlers:  failed to build
chickenPackages_5.chickenEggs.tcp6:  failed to build
chickenPackages_5.chickenEggs.udp6:  failed to build
```
`tcp6`, `udp6`, and `spiffy-cgi-handlers`, all depend on `socket`, which I'm looking at rn

I have a draft PR here with the version bump: #328009
