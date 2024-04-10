From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adventure-games-studio: init at 3.6.1.23
Date: Wed, 10 Apr 2024 20:55:02 +0000
Message-ID: <303177.r1992635345@nixpkgs.nixlore.dev>
In-Reply-To: <303177@nixpkgs.nixlore.dev>
References: <303177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303177#pullrequestreview-1992635345
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One concern I have is AGS is undergoing active development that will break backwards compatibility with older games. @ericoporto Do you have any thoughts on this? Should we package this version as `ags`, and when 4 comes along, rename the binary to `ags3` or something similar?
