From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Fri, 10 Nov 2023 19:36:24 +0000
Message-ID: <265964.c1806330096@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1806330096
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: all I'm trying to do is replace this [very simple use of cleanSource(With)](https://spectrum-os.org/git/spectrum/tree/lib/eval-config.nix?id=f6ea0fff7bab3e3a0428f0675691ddea83a855f7#n26), and then add some additional filtering on top for individual components.  I'd consider this a fairly basic use case.
