From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] besu: Use jemalloc & add tests
Date: Wed, 24 Jan 2024 14:08:58 +0000
Message-ID: <282523.c1908196390@nixpkgs.nixlore.dev>
In-Reply-To: <282523@nixpkgs.nixlore.dev>
References: <282523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282523#issuecomment-1908196390
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been issues with the Darwin-based test for jemalloc. Unfortunately, I don't have access to a Mac computer. I have added some debug output to the test and will check later on, what the ofBorg evaluation yields.
