From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 13:58:12 +0000
Message-ID: <282034.c1904060193@nixpkgs.nixlore.dev>
In-Reply-To: <282034@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#issuecomment-1904060193
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, a package's runtime closure should never depend on `dev` outputs or gcc.

Sure, and 300 MB is a good reason to work on this.

I still wonder where you actually want to save these 300 MB. Is it on slurm servers, compute nodes, or where? Will you not have all kinds of development tools, including gcc, installed, anyway?
