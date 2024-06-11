From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] hercules-ci-agent: fix justStaticExecutables on aarch64-darwin
Date: Tue, 11 Jun 2024 12:33:14 +0000
Message-ID: <319051.c2160647627@nixpkgs.nixlore.dev>
In-Reply-To: <319051@nixpkgs.nixlore.dev>
References: <319051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319051#issuecomment-2160647627
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Check cherry-picks** [...] Failing

This correctly detected that [this](https://github.com/NixOS/nixpkgs/pull/315167/files#diff-2664ba5360d2281d790b65df7df6750971f1e6398a30b15af10c7cbb277a6927) wasn't backported, but the intent of #318961 is precisely to revert that workaround and fix the root cause, so it all works out.

Let's wait for ofborg.
