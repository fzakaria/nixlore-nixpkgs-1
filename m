From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Fri, 06 Jun 2025 02:02:42 +0000
Message-ID: <395169.c2947789338@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2947789338
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've put together a patch for ld64 which filters RPATHS, allowing libgccjit and Emacs with nativecomp to build and run again:

I tested this patch and am able to reenable native comp on emacs. would love to see this get merged so native comp works again without needing to rebuild the world on every update.
