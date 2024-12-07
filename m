From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: fix "mupdf not found" import error
Date: Sat, 07 Dec 2024 05:40:49 +0000
Message-ID: <334596.c2524949083@nixpkgs.nixlore.dev>
In-Reply-To: <334596@nixpkgs.nixlore.dev>
References: <334596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334596#issuecomment-2524949083
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ModuleNotFoundError: No module named 'mupdf'

Any idea why that's not caught by `pythonImportsCheck`?
