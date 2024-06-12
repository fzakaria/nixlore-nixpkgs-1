From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Wed, 12 Jun 2024 21:10:33 +0000
Message-ID: <310617.r2114214553@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#pullrequestreview-2114214553
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S If you'd use `python311Packages.babeltrace` and not `python3Packages.babeltrace` in the commit prefixes, you'd convince ofborg to build this attributes for you automatically. (The `python3Packages` prefixed attributes are not discovered by Hydra and hence are not discoved by ofborg as well).
