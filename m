From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.bidict` on darwin
Date: Fri, 29 Mar 2024 18:44:29 +0000
Message-ID: <299933.c2027596351@nixpkgs.nixlore.dev>
In-Reply-To: <299933@nixpkgs.nixlore.dev>
References: <299933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299933#issuecomment-2027596351
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why this suddenly started failing after it worked fine for the last 11 days.

In my observation, it only breaks on [this commit](https://github.com/NixOS/nixpkgs/commit/10bca7eddf27daf4206899bedf36b410389de0a4), the [commit before that](https://github.com/NixOS/nixpkgs/commit/76ea2eb90fc9f732662055fc0e07b3e155ad2e84) works just fine. That's extremely weird.
