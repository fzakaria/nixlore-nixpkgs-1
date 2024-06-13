From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: 4.4.2 -> 4.4.4; fix build
Date: Thu, 13 Jun 2024 11:23:00 +0000
Message-ID: <319522.c2165371728@nixpkgs.nixlore.dev>
In-Reply-To: <319522@nixpkgs.nixlore.dev>
References: <319522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319522#issuecomment-2165371728
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remove nested with at meta. [optional]

I disagree, I prefer the `with;` syntax as-is.

> commit message: fix build should be at body. (I can squash it, in case you don't feel like it.)

I disagree. The commit does two things at once and both should be visible from reading the first line.
