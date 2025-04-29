From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kew: 3.1.2 -> 3.2.0, linux audio fix
Date: Tue, 29 Apr 2025 20:56:34 +0000
Message-ID: <401236.r2805067982@nixpkgs.nixlore.dev>
In-Reply-To: <401236@nixpkgs.nixlore.dev>
References: <401236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401236#pullrequestreview-2805067982
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The package builds and the diff looks good, but unfortunately, `kew` won't play sound in my system. An `strace` reveals that it seems to try dynamically loading `libpulse`, `libasound` and `libjack` but finds none of these libraries. It seems like this issue was mentioned before in #351641. Were the changes suggested there never implemented, or is this a regression?
