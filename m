From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sat, 05 Jul 2025 21:52:42 +0000
Message-ID: <406638.r2990692662@nixpkgs.nixlore.dev>
In-Reply-To: <406638@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#pullrequestreview-2990692662
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My quick `rg` math says that dropping the three IMO erroneous substitutions of `echo`, `kill`, and `test` (which are already dependency injected through patching the bash shebang at the top) drops 203 mutations in the patch file.

This looks like the right direction to me, though, megapatch though it may be.
