From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.beancount: 2.3.6 -> 3.0.0
Date: Wed, 10 Jul 2024 09:13:13 +0000
Message-ID: <320696.c2219976873@nixpkgs.nixlore.dev>
In-Reply-To: <320696@nixpkgs.nixlore.dev>
References: <320696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320696#issuecomment-2219976873
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be feasible to maintain both versions (v2 and v3) of Beancount in nixpkgs? Version 2 is required (apparently exclusively) for `fava`, but users should transition to v3 since v2 is now deprecated.
