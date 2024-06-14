From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Fri, 14 Jun 2024 11:43:20 +0000
Message-ID: <319435.c2167846236@nixpkgs.nixlore.dev>
In-Reply-To: <319435@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#issuecomment-2167846236
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to abstract it somehow to be reused across these? I think that would also have some implication on if this should come in separate PRs or one PR that changes this across many modules.
