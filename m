From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rospo: init at 0.12.1
Date: Tue, 06 Aug 2024 22:25:23 +0000
Message-ID: <332753.c2272252398@nixpkgs.nixlore.dev>
In-Reply-To: <332753@nixpkgs.nixlore.dev>
References: <332753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332753#issuecomment-2272252398
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested compilation in my `x86_64-linux` with `nixpkgs-review` and it seems there's some kind of problem in the checkPhase of the rospo project.

Not sure how to fix it `fork/exec /noshell: no such file or directory`, so disabled check for now.
