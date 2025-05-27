From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Tue, 27 May 2025 13:19:40 +0000
Message-ID: <410836.c2912491040@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#issuecomment-2912491040
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the full traceback, if you have any idea! Probably non-blocking?

Thanks for the stack trace. I tried Python 3.13 on my end but still wasn't able to reproduce. But since `pydantic_core` could be found in `uv.lock` so I guess I would better add this as dependency (I am new to Python packaging btw so please correct me were I wrong).

Could you help test whether the latest iteration solve the issue on your end? Thanks!
