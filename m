From: "AkinoKaede" <AkinoKaede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima: failed to find lima-guestagent on macOS after 1.1.1
Date: Tue, 24 Jun 2025 17:03:44 +0000
Message-ID: <419596.c3001230130@nixpkgs.nixlore.dev>
In-Reply-To: <419596@nixpkgs.nixlore.dev>
References: <419596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419596#issuecomment-3001230130
X-GitHub-Login: AkinoKaede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could [lima-vm/lima#3621](https://github.com/lima-vm/lima/pull/3621) help this issue? It was merged a few days ago and is expected to be included in version 1.1.2.

I don't think so. Lima can already solve the problem caused by symbolic links in Linux through `/proc/self/exe`, but macOS does not have a similar implementation.
