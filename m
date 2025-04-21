From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: mark cross as broken, fix cmake invocation
Date: Mon, 21 Apr 2025 01:52:16 +0000
Message-ID: <399738.c2817473677@nixpkgs.nixlore.dev>
In-Reply-To: <399738@nixpkgs.nixlore.dev>
References: <399738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399738#issuecomment-2817473677
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By default `$cmakeFlags` is empty, if cross-compiling it isn't. This ensures the build fails loudly even if meta.broken is ignored.

What are you trying to achieve with that? Are there any hidden problems with the output of cross compilation at present?
