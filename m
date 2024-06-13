From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Thu, 13 Jun 2024 20:20:33 +0000
Message-ID: <319435.c2166695590@nixpkgs.nixlore.dev>
In-Reply-To: <319435@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#issuecomment-2166695590
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like a good idea to add it to other services! I myself use xss-lock, redshift and greenclip, but in theory any service that relies on DISPLAY would fail. I'd be comfortable doing PRs for the ones I use, and any others except that maybe I should figure out how to re-set-up my startx test environment so I can test it!
