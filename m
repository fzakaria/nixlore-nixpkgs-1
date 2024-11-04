From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Mon, 04 Nov 2024 03:12:56 +0000
Message-ID: <342570.c2453752742@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-2453752742
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to `$outputDoc/copyright`, and have a `common-licenses` packages that can be symlinked to?

A specific `$outputLicense/copyright` is better, since it can be injected without modifying currently installed packages.
