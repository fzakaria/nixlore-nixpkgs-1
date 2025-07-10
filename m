From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [25.05] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Thu, 10 Jul 2025 01:12:52 +0000
Message-ID: <421135.c3054810335@nixpkgs.nixlore.dev>
In-Reply-To: <421135@nixpkgs.nixlore.dev>
References: <421135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421135#issuecomment-3054810335
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did `git log --oneline 374676...7c489 | tac | awk '{print $1}' | xargs -pn1 git cherry-pick -x` and said no to the commits that don't need cherrypicking. Also rebased on latest release-25.05. `nushellPlugins.dbus` has already been marked as broken there, so also didn't cherrypick that one. Hope this is correct this time.
