From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: remove
Date: Mon, 03 Jun 2024 19:50:17 +0000
Message-ID: <316918.c2145993962@nixpkgs.nixlore.dev>
In-Reply-To: <316918@nixpkgs.nixlore.dev>
References: <316918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316918#issuecomment-2145993962
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a perhaps slightly better implementation of this, because I noticed the `beets-unstable` package failed to compile due to the `absubmit` plugin still present in the `beetsplug` directory.
