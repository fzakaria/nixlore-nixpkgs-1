From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Wed, 10 Jul 2024 13:20:08 +0000
Message-ID: <326083.c2220494750@nixpkgs.nixlore.dev>
In-Reply-To: <326083@nixpkgs.nixlore.dev>
References: <326083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326083#issuecomment-2220494750
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's what it looked like at first to my naive eyes (a failing test).

However, it didn't make sense because it's Visidata 3.0.2 - which was released back in January 2024. Also, if I look at the Nix visidata package - there's been no changes in 6 months.

And I could have sworn visidata was working for me last week or so, before I ran `nix flake update` since then...although maybe I'm mistaken...
