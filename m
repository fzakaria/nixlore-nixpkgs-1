From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: use python 3.12 temporarily
Date: Sat, 21 Jun 2025 12:31:42 +0000
Message-ID: <418533.c2993557460@nixpkgs.nixlore.dev>
In-Reply-To: <418533@nixpkgs.nixlore.dev>
References: <418533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418533#issuecomment-2993557460
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be used both as an executable and as an importable python module. 

Can confirm that it doesn't run on Python 3.13; `disabled = pythonAtLeast "3.13"` is already added as of last PR.
