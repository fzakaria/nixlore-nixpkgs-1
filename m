From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stfl: link with libiconv on darwin
Date: Sat, 26 Oct 2024 19:27:51 +0000
Message-ID: <351499.c2439711550@nixpkgs.nixlore.dev>
In-Reply-To: <351499@nixpkgs.nixlore.dev>
References: <351499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351499#issuecomment-2439711550
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newsboat is one of three packages that use this library, and it seems like it’s had a couple of fixes since the fork, so it seems like a decent choice. I’d rather rely on Wayback Machine than a random Slackware mirror if we don’t switch, I think.
