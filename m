From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.19.7 -> 1.19.8, adopt orphan, CVE-2025-29482
Date: Sun, 11 May 2025 00:19:24 +0000
Message-ID: <405259.c2869269036@nixpkgs.nixlore.dev>
In-Reply-To: <405259@nixpkgs.nixlore.dev>
References: <405259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405259#issuecomment-2869269036
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No sure if i'm doing something wrong, but trying to run the `poc.cpp` result in a segmentation fault:
> 
> Before or after 1.19.8?

with version `1.19.8`, you can see within the valgrind report i added. The crash is due to a NULL pointer deref tho
