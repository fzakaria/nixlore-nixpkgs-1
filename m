From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpy2: add zstd
Date: Mon, 05 May 2025 13:29:10 +0000
Message-ID: <403646.c2851017401@nixpkgs.nixlore.dev>
In-Reply-To: <403646@nixpkgs.nixlore.dev>
References: <403646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403646#issuecomment-2851017401
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Built sage on both x86-linux and aarch64-darwin. It’s ok on linux, but the build failed on aarch64-darwin due to some test. Tried it again, and the second time it worked. So there seems to be some flaky test for sage on darwin. So I don’t know if that’s an issue that the maintainers of sage are already aware of or not.
> 
> Do you remember which test failed?

unfortunately no, the logs where quite difficult to make out. I'll try again and hopefully can pinpoint which.
