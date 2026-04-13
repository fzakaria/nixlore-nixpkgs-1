From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netket: init at 3.21.0
Date: Mon, 13 Apr 2026 08:11:05 +0000
Message-ID: <296740.c4234829330@nixpkgs.nixlore.dev>
In-Reply-To: <296740@nixpkgs.nixlore.dev>
References: <296740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296740#issuecomment-4234829330
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure of plum on darwin is not reproducible outside nix. I'm guessing some dependencies in their `uv.lock` is outdated?
