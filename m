From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: use ssh instead of rsh.
Date: Wed, 09 Oct 2024 22:10:53 +0000
Message-ID: <347374.c2403518022@nixpkgs.nixlore.dev>
In-Reply-To: <347374@nixpkgs.nixlore.dev>
References: <347374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347374#issuecomment-2403518022
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I  have understood by reading the source code,

- there is a configure flag,  `--with-ssh=<executable>` that hard-codes the SSH path
- at runtime CVS reads `$CVS_SSH` when set
- the `:extssh:` method will use `$CVS_SSH` if set, or fall back on ssh

It looks like it's possible to use ssh under cvs.
