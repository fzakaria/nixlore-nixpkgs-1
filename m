From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: do not run check_now test
Date: Fri, 01 Mar 2024 05:19:33 +0000
Message-ID: <292480.r1910337505@nixpkgs.nixlore.dev>
In-Reply-To: <292480@nixpkgs.nixlore.dev>
References: <292480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292480#pullrequestreview-1910337505
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've checked the source code, looks like it really does not make sense to run `check_now` test: it tests if the aliases written in the `zonenow.tab` file are valid on the current moment, and this can change after scheduled time zone change.

Built successfully on x86_64-linux, aarch64-linux, all binaries run successfully.

Reviewed-by: matshch <matshch@users.noreply.github.com>
