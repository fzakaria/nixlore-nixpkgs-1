From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add name for tris203
Date: Thu, 06 Feb 2025 19:38:54 +0000
Message-ID: <379894.c2640826156@nixpkgs.nixlore.dev>
In-Reply-To: <379894@nixpkgs.nixlore.dev>
References: <379894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379894#issuecomment-2640826156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the problem:

https://github.com/NixOS/nixpkgs/blob/67fdf2c3491f1876b8d8640f23c9459cb799ced2/.github/workflows/eval-lib-tests.yml#L4-L6

That workflow is supposed to catch this, but it only runs when lib is changed
