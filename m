From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Wed, 01 May 2024 22:21:30 +0000
Message-ID: <306216.r2034544314@nixpkgs.nixlore.dev>
In-Reply-To: <306216@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#pullrequestreview-2034544314
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I guess you could move this to `pkgs/by-name`. I think using `libsForQt5.callPackage` is not needed, and you can maybe directly extract packages from `libsForQt5`. Could you try ?
