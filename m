From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbitcoin{,-client,-explorer,-network,-protocol}: drop; boost175: drop
Date: Mon, 25 Nov 2024 08:14:09 +0000
Message-ID: <358867.c2497188828@nixpkgs.nixlore.dev>
In-Reply-To: <358867@nixpkgs.nixlore.dev>
References: <358867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358867#issuecomment-2497188828
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The outcome of a discussion in the Release Management room a while ago was that dropping packages up until release is fine, especially if they are unmaintained/EOL/at risk of becoming vulnerable during the release cycle. This library had a CVE last year when the 3.x series was still being maintained upstream so if that happened again it’s likely 24.11 would remain vulnerable without any Nixpkgs maintainer to remediate it. I don’t really care one way or the other if this is backported, though (and maybe the Boost removal makes it impactful enough that we shouldn’t, although AFAICT everyone else has long moved off this version).
