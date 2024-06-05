From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 21.0.0 -> 21.0.1
Date: Wed, 05 Jun 2024 13:27:53 +0000
Message-ID: <313752.c2149925000@nixpkgs.nixlore.dev>
In-Reply-To: <313752@nixpkgs.nixlore.dev>
References: <313752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313752#issuecomment-2149925000
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the 2nd commit related to https://github.com/NixOS/nixpkgs/pull/312641 ? If so, we should drop the workaround and send the update to staging-next. https://nixpk.gs/pr-tracker.html?pr=312641

Exactly, that did the trick. Thank you @SuperSandro2000! Rebased on top of staging-next and updated the target branch in this PR.
