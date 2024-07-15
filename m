From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Pakcages.pid: remove nose dependency
Date: Mon, 15 Jul 2024 14:14:31 +0000
Message-ID: <327372.c2228609820@nixpkgs.nixlore.dev>
In-Reply-To: <327372@nixpkgs.nixlore.dev>
References: <327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327372#issuecomment-2228609820
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit was merged after the latest upstream release, so we’ll have to vendor the patch for now, like in https://github.com/NixOS/nixpkgs/pull/326665. Please switch over to `pyproject = true; build-system = [ setuptools ];` as well. I’m confused by the “No tests included” comment too… seems like there are tests? Would we still run them after this PR? We might need `pytestCheckHook`.

Also, typo: `python3Pakcages`.
