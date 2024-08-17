From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: 0.8.40 -> 0.8.41
Date: Sat, 17 Aug 2024 02:23:45 +0000
Message-ID: <333199.c2294552612@nixpkgs.nixlore.dev>
In-Reply-To: <333199@nixpkgs.nixlore.dev>
References: <333199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333199#issuecomment-2294552612
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just a single test that calls `pgrep`. But `procps` doesn't have a `pgrep` binary on Darwin. The only solution is to ignore the test.
