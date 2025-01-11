From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Sat, 11 Jan 2025 16:34:46 +0000
Message-ID: <367757.c2585326769@nixpkgs.nixlore.dev>
In-Reply-To: <367757@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#issuecomment-2585326769
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Until there is a CI check (pretty please), I'll do a fixup run every release cycle before branch-off. The check I currently do for this is not complicated btw, just a handful of Lix patches and a shell script that runs the parser over all files.

Backport at #372975 btw.
