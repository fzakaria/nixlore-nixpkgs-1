From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.numpy_2: 2.0.1 -> 2.1.0
Date: Fri, 23 Aug 2024 10:11:38 +0000
Message-ID: <336284.c2306764885@nixpkgs.nixlore.dev>
In-Reply-To: <336284@nixpkgs.nixlore.dev>
References: <336284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336284#issuecomment-2306764885
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the following locally drains all memory from my machine and eventually fails... Not sure why, let's see ofborg dealing with it:

@ofborg build python312Packages.numba.passthru.tests.withSandbox
