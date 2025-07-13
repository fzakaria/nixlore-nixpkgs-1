From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Sun, 13 Jul 2025 19:51:57 +0000
Message-ID: <423311.c3067268493@nixpkgs.nixlore.dev>
In-Reply-To: <423311@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#issuecomment-3067268493
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because upstream is removing all environment variables, instead of just the ones that he wants to remove:

[See upstream](https://github.com/jmdaly/llm-github-copilot/blob/57832624dad10a9e9afb96dc4dd9a1607793daae/tests/conftest.py#L30). I've also [created a bug report upstream](https://github.com/jmdaly/llm-github-copilot/issues/25) for this.
