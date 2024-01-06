From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix static check platform
Date: Sat, 06 Jan 2024 11:13:54 +0000
Message-ID: <279097.c1879639915@nixpkgs.nixlore.dev>
In-Reply-To: <279097@nixpkgs.nixlore.dev>
References: <279097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279097#issuecomment-1879639915
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it just a coincidence that they were created within hours of each other?

I think so — I don't think I was even on staging-next when I was working on mine.

But once mine is merged (which will be a full stdenv rebuild), we can probably remove the exception for aarch64 entirely, because the bug mentioned in the comment will be fixed.
