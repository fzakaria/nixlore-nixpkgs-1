From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] qgroundcontrol: 4.4.5 -> 5.1.5
Date: Wed, 28 Oct 2026 08:50:07 +0000
Message-ID: <412266.c6464681280@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266#issuecomment-6464681280
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Pandapip1, no rush at all, just checking in. If splitting the libraries out turns out to be more work than expected, I'd be happy to help: I could package some of them (mavlink, libevents, PX4-GPSDrivers, ulog_cpp…) as separate derivations in PRs of their own that this one can then use, or open a fresh PR for 5.1.5 on top of them if you'd rather hand it over. Just let me know which you prefer.

(Prepared with the help of Claude Code.)
