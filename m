From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Sun, 29 Jun 2025 14:21:12 +0000
Message-ID: <419402.c3016744624@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#issuecomment-3016744624
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should even separate update commits be squashed into one?

I think so, yes. But it's not a hard rule. As long as the individual commits work, then it's fine. But please edit the commit message of the first commit (all the internal history fixups isn't relevant anymore), and try using the new versionCheckKeepEnvironment option for simpler/smaller Nix package expr?
