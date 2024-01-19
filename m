From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various VSCode / VSCodium extension themes
Date: Fri, 19 Jan 2024 20:53:59 +0000
Message-ID: <280941.c1901099855@nixpkgs.nixlore.dev>
In-Reply-To: <280941@nixpkgs.nixlore.dev>
References: <280941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280941#issuecomment-1901099855
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I got it.

So, to summarize, one commit should be atomic and contain only 1 extension insertion, including the maintainership attribute. And you need to do that 5 times since you're adding 5 new extensions.
