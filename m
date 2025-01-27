From: "andrew-myer" <andrew-myer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.74.0 -> 1.104.0
Date: Mon, 27 Jan 2025 23:30:32 +0000
Message-ID: <355763.c2617129200@nixpkgs.nixlore.dev>
In-Reply-To: <355763@nixpkgs.nixlore.dev>
References: <355763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355763#issuecomment-2617129200
X-GitHub-Login: andrew-myer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixpkgs-review` on the `python312` and `python313` versions separately looks to be working. When `nixpkgs-review` is run for both, the `PYTHONPATH` only has references to the python13 packages.
