From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: expose `enableCET` as overridable argument, default `permissive`
Date: Sun, 03 Mar 2024 16:06:43 +0000
Message-ID: <288052.c1975208080@nixpkgs.nixlore.dev>
In-Reply-To: <288052@nixpkgs.nixlore.dev>
References: <288052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288052#issuecomment-1975208080
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be a gentler way to introduce CET-compiled binaries into general usage: the "permissive" mode will silently disable CET when a non-CET-compiled .so rather than throwing an error.

While I understand the immediate effect, what's the rationale behind that? That this currently produces e.g. libs without CET if built on a builder that's too old (AFAIU `--enable-cet=auto` is the default for gcc)?
