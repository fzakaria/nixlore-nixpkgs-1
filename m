From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use the maintainer type in checkMeta
Date: Sat, 06 Jul 2024 12:54:55 +0000
Message-ID: <272290.c2211761939@nixpkgs.nixlore.dev>
In-Reply-To: <272290@nixpkgs.nixlore.dev>
References: <272290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272290#issuecomment-2211761939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this again. Currently there are tests scattered all over the place related to the properties a maintainer should have. It would be nice if we could merge this into `lib.types.maintainer` or something, and merge the remaining tests that require networking into another place.
