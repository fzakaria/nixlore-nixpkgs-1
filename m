From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgcc
Date: Thu, 28 Mar 2024 20:15:40 +0000
Message-ID: <299240.c2026035905@nixpkgs.nixlore.dev>
In-Reply-To: <299240@nixpkgs.nixlore.dev>
References: <299240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299240#issuecomment-2026035905
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do you mean by "special treatment"?

To make it obvious that the error was caused by an OOM. Flakes are supposed to be reproducible. OOM errors obviously break reproduciblity.
