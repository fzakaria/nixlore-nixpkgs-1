From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.05] github-runner: 2.317.0 -> 2.319.1
Date: Thu, 15 Aug 2024 01:52:08 +0000
Message-ID: <333767.c2290333725@nixpkgs.nixlore.dev>
In-Reply-To: <333767@nixpkgs.nixlore.dev>
References: <333767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333767#issuecomment-2290333725
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've attempted to build github-runner from the commit in this PR, and there's a small search-and-replace error in the deps update -- it's accidentally matched the name of the `System.IO.Hashing` module, which has been mangled into `System.IO.sha256ing`, which causes a build failure.

Gah!  I fixed that locally but forgot to push :(

Thanks for the catch!
