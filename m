From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: Local documentation shows status code 404
Date: Fri, 14 Mar 2025 13:03:27 +0000
Message-ID: <389787.c2724624257@nixpkgs.nixlore.dev>
In-Reply-To: <389787@nixpkgs.nixlore.dev>
References: <389787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389787#issuecomment-2724624257
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found something here that could shed some insight on where the problem is depends:

https://linuxcontainers.org/incus/docs/main/packaging/#documentation

> For that to work, the documentation provided in the release tarball should be shipped as part of the package and its path be passed to Incus through the INCUS_DOCUMENTATION environment variable.
