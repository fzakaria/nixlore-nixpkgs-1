From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmolcas: remove static libraries in output
Date: Tue, 29 Oct 2024 21:46:43 +0000
Message-ID: <352074.c2445390645@nixpkgs.nixlore.dev>
In-Reply-To: <352074@nixpkgs.nixlore.dev>
References: <352074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352074#issuecomment-2445390645
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> If we don't want to drop libraries entirely, I would rather vote for building the shared libs instead of the static ones. They are also much smaller.

What are these libraries needed for? If they are used by another program, we could put them in them `lib` output?
