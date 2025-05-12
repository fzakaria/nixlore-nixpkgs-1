From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: 0.59.0 -> 0.61.2
Date: Mon, 12 May 2025 21:19:32 +0000
Message-ID: <405740.c2874143193@nixpkgs.nixlore.dev>
In-Reply-To: <405740@nixpkgs.nixlore.dev>
References: <405740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405740#issuecomment-2874143193
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary passed a smoke test on x86_64-linux locally.

See https://github.com/open-policy-agent/conftest/releases/tag/v0.60.0 for notice of breaking change re: Rego v1, though it is still (and indefinitely) possible to specify `--rego-version v0` to continue to use v0 syntax.

I guess we should mention this in the release notes.
