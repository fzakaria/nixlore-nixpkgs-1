From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpeas2 cannot find lua lgi package
Date: Sun, 07 Apr 2024 16:56:04 +0000
Message-ID: <301380.c2041529232@nixpkgs.nixlore.dev>
In-Reply-To: <301380@nixpkgs.nixlore.dev>
References: <301380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301380#issuecomment-2041529232
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libpeas2 builds when cherry picking [b8be016](https://github.com/NixOS/nixpkgs/commit/b8be0164260e61c1859d12b5d973c0f3f67d379c) and [c55b4db](https://github.com/NixOS/nixpkgs/commit/c55b4dbcd2af7ff8065ee4fece2c8793427ec88b) onto nixos-unstable.

For others wishing to track the status of #300905, the PR adding these commits:

<https://nixpk.gs/pr-tracker.html?pr=300905>

Unfortunately, it looks as though the changes have been stuck on the `staging` branch for a few days.  I haven't yet cherry-picked those commits to verify since I expected them to appear in `master` sooner.  But I will try to get to verifying a few hours from now.

I'm having some trouble following the chain of related PRs.  @vcunat (or anyone else) do you have a better sense of when we might see those changes make it out of `staging`?
