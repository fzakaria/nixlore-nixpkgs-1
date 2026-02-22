From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmllint hook 3: the hookening
Date: Sun, 22 Feb 2026 08:48:22 +0000
Message-ID: <318190.c3940518450@nixpkgs.nixlore.dev>
In-Reply-To: <318190@nixpkgs.nixlore.dev>
References: <318190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318190#issuecomment-3940518450
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Time for a yearly qmllintHook check-in: this might actually be finishable now. There's only ~30 total packages in kdePackages that can't be built on this branch, and most of them are blocked by KWin or trivial fixes (both pending).
