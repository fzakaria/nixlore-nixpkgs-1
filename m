From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo,clippy,rustc,rustfmt: 1.79.0 -> 1.80.0
Date: Tue, 06 Aug 2024 18:13:10 +0000
Message-ID: <332153.c2271869048@nixpkgs.nixlore.dev>
In-Reply-To: <332153@nixpkgs.nixlore.dev>
References: <332153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332153#issuecomment-2271869048
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wezterm from passthru.tests is failing.  I don't think this is a blocker.  It's sadly just one of lots of packages that maintainers will have to get updated to build with 1.80.0, and we can't hold back indefinitely until they're all fixed, because in the meantime other packages will start requiring the new Rust version.  I will be putting together a list of packages I know are affected and pinging maintainers, so they'll have a chance to get their packages fixed.  (cc @SuperSandro2000 who added it to passthru.tests)
