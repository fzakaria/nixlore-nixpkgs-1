From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python312Packages.celery: disable flaky test
Date: Mon, 11 Nov 2024 02:05:24 +0000
Message-ID: <354728.c2467091047@nixpkgs.nixlore.dev>
In-Reply-To: <354728@nixpkgs.nixlore.dev>
References: <354728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354728#issuecomment-2467091047
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it seems this was caused by a patch in python for a CVE. Upstream has this patch which they released in 1.7.4:

https://github.com/ikvk/imap_tools/commit/3e4f9142f4486f5e487461e74244cfca574b0d93

I'll try just backporting the fix.
