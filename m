From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Tue, 17 Jun 2025 06:46:19 +0000
Message-ID: <417331.c2979141640@nixpkgs.nixlore.dev>
In-Reply-To: <417331@nixpkgs.nixlore.dev>
References: <417331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417331#issuecomment-2979141640
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this is being addressed in #416177.

@limwa are you sure your failure is caused by that one specific test and not the test runner itself crashing? Because my experience is the latter, it crashes with `SIGSEGV` on `x86_64-linux` only. And `SIGSEGV` is also present in the log snippet you posted.
