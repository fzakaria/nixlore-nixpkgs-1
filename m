From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools: fix wrapper build on FreeBSD native
Date: Mon, 20 May 2024 14:25:39 +0000
Message-ID: <311762.c2120571775@nixpkgs.nixlore.dev>
In-Reply-To: <311762@nixpkgs.nixlore.dev>
References: <311762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311762#issuecomment-2120571775
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some tests and determined that the outputsToInstall diff was actually unnecessary for building stdenv or the bootstrap files so I removed it. If it becomes necessary later we can add it then :)
