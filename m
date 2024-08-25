From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Sun, 25 Aug 2024 19:21:30 +0000
Message-ID: <337285.c2308964059@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2308964059
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And all credit for `replaceVars` goes to @philiptaron for https://github.com/NixOS/nixpkgs/pull/301350 :) (We also had `substituteAll` already for a long time, but we’re moving over to `replaceVars`.)
