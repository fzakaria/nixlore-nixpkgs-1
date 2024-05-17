From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.40
Date: Fri, 17 May 2024 16:37:25 +0000
Message-ID: <311340.r2063907341@nixpkgs.nixlore.dev>
In-Reply-To: <311340@nixpkgs.nixlore.dev>
References: <311340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311340#pullrequestreview-2063907341
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, thanks for the PR!

Upstream does have tests, though. Here's how to run them.

And, actually, the failing test just pointed us at a issue we wouldn't have noticed otherwise, hardcoded `pgrep` binary: https://github.com/lra/mackup/blob/77e81127c718d12377889aa87b3a1c7501939143/mackup/utils.py#L286.
