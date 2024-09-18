From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dissent: fix `/usr/bin` path
Date: Wed, 18 Sep 2024 09:18:27 +0000
Message-ID: <342742.c2357937152@nixpkgs.nixlore.dev>
In-Reply-To: <342742@nixpkgs.nixlore.dev>
References: <342742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342742#issuecomment-2357937152
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it should be an absolute path, so we probably should use $out/bin/dissent.
