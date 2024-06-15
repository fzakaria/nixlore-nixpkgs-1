From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: replace name with pname
Date: Sat, 15 Jun 2024 07:46:11 +0000
Message-ID: <315183.r2120253831@nixpkgs.nixlore.dev>
In-Reply-To: <315183@nixpkgs.nixlore.dev>
References: <315183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315183#pullrequestreview-2120253831
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for doing this PR, however I don't agree with reusing `pname` here and there. If you modify a line, make sure it is valid and following best practices.

I added code suggestion comments to explain my view on this.
