From: "neongreen-sc" <neongreen-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nb: `nb shell` doesn't work (uses normal bash but should be using interactive bash?)
Date: Mon, 20 Jan 2025 09:24:05 +0000
Message-ID: <374606.c2601861664@nixpkgs.nixlore.dev>
In-Reply-To: <374606@nixpkgs.nixlore.dev>
References: <374606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374606#issuecomment-2601861664
X-GitHub-Login: neongreen-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bash can be run in non-interactive mode but the interpreter for the nb script has nothing to do with the nb shell subcommand.

I think `nb shell` just calls `read` of the bash that is used to run `nb` -- no? At least that's my understanding of the code
