From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan: fix static build
Date: Tue, 13 May 2025 02:14:48 +0000
Message-ID: <405270.c2874822347@nixpkgs.nixlore.dev>
In-Reply-To: <405270@nixpkgs.nixlore.dev>
References: <405270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405270#issuecomment-2874822347
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `qownnotes` is a new failure; Hydra denies having `vessel` and `kzipmix` jobs.

Not sure why `qownnotes` would care… Just in cas @pbek @totoroot @matthiasbeyer 

@ofborg build qownnotes
