From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Sun, 25 Aug 2024 19:20:19 +0000
Message-ID: <337285.c2308963712@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2308963712
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wow, that Base64…

This seems like an improvement over the status quo, so if the PR title and commit message are updated I’m happy to merge. But we should really stop it doing this, upstream response or not; a quick diff of the decoded blob compared to our package should be enough to tell if there’s any good reason for this weird obfuscated code. Let’s hope it’s not backdoored or something 🫠
