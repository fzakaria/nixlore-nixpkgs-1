From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Sun, 18 Jan 2026 23:39:29 +0000
Message-ID: <410837.c3765883328@nixpkgs.nixlore.dev>
In-Reply-To: <410837@nixpkgs.nixlore.dev>
References: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837#issuecomment-3765883328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sphinx-hoverxref is archived upstream, but still being used by hypothesis, a very high profile package. The removal upstream is tracked in https://github.com/HypothesisWorks/hypothesis/issues/4347.

Yanking the hypothesis docs closure and removing `sphinx-hoverxref` in https://github.com/NixOS/nixpkgs/pull/481193
