From: "andersstorhaug" <andersstorhaug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb coredumps on 24.05 calling into `cxx1112regex_traits`
Date: Sun, 18 Aug 2024 02:05:30 +0000
Message-ID: <319537.c2295064235@nixpkgs.nixlore.dev>
In-Reply-To: <319537@nixpkgs.nixlore.dev>
References: <319537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319537#issuecomment-2295064235
X-GitHub-Login: andersstorhaug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note, apparently Snowflake is using 7.3.43 in production -- it appears to be, unofficially, the latest stable release.

Hopefully we get a little clarity around that from the FDB folks moving forward, but perhaps NixPkgs could be updated to this version sometime soon.
