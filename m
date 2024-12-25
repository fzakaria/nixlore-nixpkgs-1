From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: reiser4progs and partitionmanager after staging-next 2024-12-04 #361878
Date: Wed, 25 Dec 2024 16:04:18 +0000
Message-ID: <367696.c2561938696@nixpkgs.nixlore.dev>
In-Reply-To: <367696@nixpkgs.nixlore.dev>
References: <367696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367696#issuecomment-2561938696
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should absolutely remove reiser4progs as a dependency for partition manager. The number of users of that combination is bound to be *very* small. I think we should otherwise leave in `reiser4progs`.
