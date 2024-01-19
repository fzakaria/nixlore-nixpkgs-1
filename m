From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Fri, 19 Jan 2024 10:24:51 +0000
Message-ID: <281183.c1900139533@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1900139533
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled the python pytests and the CLI does build and the self-test works, should we disable them for now and wait for an anwser upstream as I fear that upstream might not rely on the full suite of pytest tests but most likely the `az self-test` output.

But I need to investigate further.

What do you think about this @katexochen ?
