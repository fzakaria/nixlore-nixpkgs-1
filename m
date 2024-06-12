From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: add glibc.dev to default includes
Date: Wed, 12 Jun 2024 14:00:06 +0000
Message-ID: <319033.c2163086912@nixpkgs.nixlore.dev>
In-Reply-To: <319033@nixpkgs.nixlore.dev>
References: <319033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319033#issuecomment-2163086912
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
I want to check things a bit more (especially around that warning) so please give me a few days.

Let's also add a test that at least one of these shipped .bt script works (execsnoop is probably easy enough to check output?), we really ought to have noticed that they stopped working with the latest release.
I'll do that if you don't have time/want to dig into this.
