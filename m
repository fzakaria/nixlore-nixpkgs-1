From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Wed, 11 Jun 2025 14:01:22 +0000
Message-ID: <415566.c2962935992@nixpkgs.nixlore.dev>
In-Reply-To: <415566@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#issuecomment-2962935992
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can’t really imagine a justification for making an exception to the policy of not supporting macOS releases that are out of Apple security support that we’re just enacting this release to extend support to 29.11. I’m not sure if I’m interpreting you correctly though – I thought you were saying we should commit to 27.11 as the latest release, but I’m happy to put it back to the 26.11–28.11 range if we’re not confident about that :)

I picked 29.11 because that would be the first version with macOS 28 (which is the first release with Rosetta 2 only for old games) as a minimum version in nixpkgs.

- 25.11 = macOS 14 (SDKs: 14.4, 15.5, 26.x)
- 26.11 = macOS 15 (SDKs: 15.5, 26.x, 27.y)
- 27.11 = macOS 26 (SDKs: 26.x, 27.y, 28.z)
- 28.11 = macOS 27 (SDKs: 27.y, 28.z, 29.a)
- 29.12 = macOS 28 (SDKs: 28.z, 29.a, 30.b)
