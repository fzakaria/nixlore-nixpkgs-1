From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crabfit-api: fix Rust 1.80.0 build regression
Date: Tue, 20 Aug 2024 00:07:18 +0000
Message-ID: <335472.c2297725288@nixpkgs.nixlore.dev>
In-Reply-To: <335472@nixpkgs.nixlore.dev>
References: <335472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335472#issuecomment-2297725288
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are so many crates being updated, not just time?

When I attempted `cargo update time`, nothing changed (I presume one of the package's other dependencies has a strict requirement for `time`), so I resorted to a full `cargo update`.

> This package has no maintainer — are you interested?

I don't personally use this package, so I don't feel that I'd adequately maintain the package.
