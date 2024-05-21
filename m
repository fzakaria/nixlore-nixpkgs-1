From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: 0.4.0 -> 0.6.0rc2
Date: Tue, 21 May 2024 14:32:45 +0000
Message-ID: <287239.c2122777771@nixpkgs.nixlore.dev>
In-Reply-To: <287239@nixpkgs.nixlore.dev>
References: <287239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287239#issuecomment-2122777771
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need the rc version or can we use a release before that?

Unfortunately no, as the last release `0.5.1` is also not compilable on kernel 6.9 (which is already landed in unstable branch). Related pr https://github.com/daeuniverse/dae/pull/483 is not appliable for `0.5.1` too.
