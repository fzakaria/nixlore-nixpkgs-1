From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Fri, 17 Jan 2025 18:38:41 +0000
Message-ID: <374461.c2598979375@nixpkgs.nixlore.dev>
In-Reply-To: <374461@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#issuecomment-2598979375
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I tested this derivation by doing `import pypdfium2` while PYTHONPATH is set to include the output. Tests included in the repo also pass, but that's about it.
