From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.deepdiff: 7.0.1 -> 8.0.1
Date: Sun, 20 Oct 2024 13:07:56 +0000
Message-ID: <348567.c2424953075@nixpkgs.nixlore.dev>
In-Reply-To: <348567@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567#issuecomment-2424953075
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK Great the dbt failures are not new failure, e.g:

https://hydra.nixos.org/build/274882178

I'm not going to fix that as it is unrelated to this update. The maintainers of these packages will become aware of these failures at some point. Will let ofborg ping the maintainers and will wait a day or two, and will merge afterwards if no objections arise.
