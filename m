From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos-rebuild: move $SSHOPTS declaration after fun definitions
Date: Sun, 14 Jul 2024 17:59:09 +0000
Message-ID: <326636.r2176693825@nixpkgs.nixlore.dev>
In-Reply-To: <326636@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636#pullrequestreview-2176693825
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation LGTM after moving `cleanup`.

To prevent future regressions, could you add a test case for `-i`?
`passthru.tests` lists a few, and the `target-host` one looks suitable for extending.
