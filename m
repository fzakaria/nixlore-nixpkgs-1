From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgmodeler: add darwin build
Date: Mon, 08 Apr 2024 13:08:23 +0000
Message-ID: <301513.c2042717241@nixpkgs.nixlore.dev>
In-Reply-To: <301513@nixpkgs.nixlore.dev>
References: <301513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301513#issuecomment-2042717241
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed `pgmodeler` only starts on Mac when directly running it in its directory. The last commit fixes it by correcting the prefix and symlinking the executables to `$out/bin`. It now is in `$PATH`
