From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix building on i686-linux
Date: Thu, 06 Mar 2025 18:25:36 +0000
Message-ID: <372178.c2704626599@nixpkgs.nixlore.dev>
In-Reply-To: <372178@nixpkgs.nixlore.dev>
References: <372178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372178#issuecomment-2704626599
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a new version of this pull request. Here are the changes:

- It’s been rebased to fix the merge conflicts.
- The Node.js-related tests are now disabled on `i686-linux` in order to work around [this bug](https://github.com/NixOS/nixpkgs/issues/387658).
