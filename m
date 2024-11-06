From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.10.1 -> 8.11.0
Date: Wed, 06 Nov 2024 12:22:26 +0000
Message-ID: <353968.c2459610182@nixpkgs.nixlore.dev>
In-Reply-To: <353968@nixpkgs.nixlore.dev>
References: <353968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353968#issuecomment-2459610182
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce this on `HEAD^` of this branch.

correction: I can actually not reproduce this segfault on staging.

Build log of `curl.tests.pycurl`:

https://gist.github.com/Scrumplex/8c14c10bc0d88c6a894e460b3038c429
