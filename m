From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glamoroustoolkit: use system libgit2
Date: Wed, 10 Jan 2024 16:43:44 +0000
Message-ID: <280018.c1885213893@nixpkgs.nixlore.dev>
In-Reply-To: <280018@nixpkgs.nixlore.dev>
References: <280018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280018#issuecomment-1885213893
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you reproduce the issue (with an unmodified VM)?

By just trying to use git in GT. Here's the stacktrace: https://gist.github.com/suhr/aa524c8b5cfe3a714116f90bc2247738.
This issue seems to be somewhat relevant: https://github.com/libgit2/pygit2/issues/1013
