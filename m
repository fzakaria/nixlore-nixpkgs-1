From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Tue, 06 Feb 2024 22:45:11 +0000
Message-ID: <283878.c1930896411@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-1930896411
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly confident I could make a test with localhost-only networking via`python -m http.server --bind 127.0.0.1`. On darwin I think this can be done with the `__darwinallowlocalnetworking` flag, not sure if there is something analogous for linux.

Could also just make it a nixosTest I guess?
