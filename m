From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xtreemfs: fix, format
Date: Mon, 18 Nov 2024 18:32:20 +0000
Message-ID: <356725.c2483819080@nixpkgs.nixlore.dev>
In-Reply-To: <356725@nixpkgs.nixlore.dev>
References: <356725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356725#issuecomment-2483819080
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it doesn't build with `strictDeps` without `which` being moved to `nativeBuildInputs` because it is used in the `Makefile`. So yes, that makes more sense.
