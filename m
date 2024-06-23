From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db4: fix configure with llvm
Date: Sun, 23 Jun 2024 07:35:56 +0000
Message-ID: <320187.r2134171719@nixpkgs.nixlore.dev>
In-Reply-To: <320187@nixpkgs.nixlore.dev>
References: <320187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320187#pullrequestreview-2134171719
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**suggestion**: I would use `lib.optionals` here.

Using https://conventionalcomments.org/ for the first time on `nixpkgs`!
