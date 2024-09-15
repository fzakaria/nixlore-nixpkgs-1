From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.lang*: update
Date: Sun, 15 Sep 2024 18:30:53 +0000
Message-ID: <341921.c2351722223@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921#issuecomment-2351722223
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Once #342114 lands, you can set up an update by typing `nix-shell maintainers/scripts/update.nix --argstr package python3Packages.langchain-core` and the whole group will be updated as needed. (That may need bug fixes as tests and dependencies change, but it should be fairly quick.)
