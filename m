From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.numpy
Date: Wed, 16 Jul 2025 22:44:08 +0000
Message-ID: <425456.c3081573890@nixpkgs.nixlore.dev>
In-Reply-To: <425456@nixpkgs.nixlore.dev>
References: <425456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425456#issuecomment-3081573890
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That marks `python39Packages.numpy` as broken.
We want `disabled = pythonOlder "3.11"`: https://github.com/numpy/numpy/blob/v2.3.1/pyproject.toml#L19
