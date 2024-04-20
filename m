From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.infercnv: fixed build
Date: Sat, 20 Apr 2024 19:43:49 +0000
Message-ID: <300536.c2067765446@nixpkgs.nixlore.dev>
In-Reply-To: <300536@nixpkgs.nixlore.dev>
References: <300536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300536#issuecomment-2067765446
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, the sandbox prevents sideffects so it doesn't find a python. The solution is to patch `findpython` to fall back to `python3` in this case.

Which means we should add `python3` as a buildInput of `{findpython}`?
