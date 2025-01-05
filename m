From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 05 Jan 2025 19:17:21 +0000
Message-ID: <355847.c2571724648@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2571724648
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval action doesn’t properly fail on warnings, which is a regression from ofborg; see https://github.com/NixOS/nixpkgs/issues/371223. (It’d be great to get some insight into what attribute is causing the warnings, as that was a consistent pain point of ofborg-eval, but not failing at all is the bigger issue.)
