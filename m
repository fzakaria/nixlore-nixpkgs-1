From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata make package upstream aligned
Date: Sun, 13 Jul 2025 07:01:50 +0000
Message-ID: <424414.c3066677540@nixpkgs.nixlore.dev>
In-Reply-To: <424414@nixpkgs.nixlore.dev>
References: <424414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424414#issuecomment-3066677540
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good but I don't understand the problem with the wait, doesn't systemd timeout the wait if netdata didn't come up?
