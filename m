From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq crash when copying blocks
Date: Fri, 26 Apr 2024 18:01:50 +0000
Message-ID: <282430.c2079846224@nixpkgs.nixlore.dev>
In-Reply-To: <282430@nixpkgs.nixlore.dev>
References: <282430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282430#issuecomment-2079846224
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add a bit of context to this: I believe at least _some_ of the reports in https://github.com/logseq/logseq/issues/10549 relate to this issue, and although [one user mentions using NixOS/nixpkgs](https://github.com/logseq/logseq/issues/10549#issuecomment-2056877499) (besides me), at least [one non-Nixpkgs user](https://github.com/logseq/logseq/issues/10549#issuecomment-2078314306) shared logs that seem consistent with the one in this issue.
So I think it's _possible_ this is an upstream problem more than it is a packaging one.
