From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimports from gotools seems to depend on go at runtime in some cases.
Date: Tue, 18 Mar 2025 18:53:59 +0000
Message-ID: <390770.c2734407407@nixpkgs.nixlore.dev>
In-Reply-To: <390770@nixpkgs.nixlore.dev>
References: <390770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390770#issuecomment-2734407407
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually asked in NixOs Matrix chat about this, and the consensus was that gotools cannot know the go version, thats why this PR is probably not ideal. But I am unsure as well. Otherwise it looks good.
