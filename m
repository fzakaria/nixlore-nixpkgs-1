From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 12:34:04 +0000
Message-ID: <326368.c2262928769@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#issuecomment-2262928769
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please only add clean commits. By clean I mean, no:

> Merge branch 'NixOS:master' into patch-1

First commit should be:
> maintainers: add dvaerum

Order matters because of bisecting. (Which would error in **eval**!)

Second commit should be:
> cobang: add support aarch64-linux
> cobang: add dvaerum as maintainer

You could make the `cobang` change a single commit. But then, you have to add to the body of commit message what you are doing. You are doing two actions. So you comment that.

Options are: 3 commits or 2 commits (adding information to body of commit). Up to you.
