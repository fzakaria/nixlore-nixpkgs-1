From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Fri, 12 Jul 2024 19:04:38 +0000
Message-ID: <325926.c2226199473@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#issuecomment-2226199473
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@de11n Some conflicts, but otherwise looks good, especially if we skip the treewise rename commit for now.

I would maybe shoot an email to https://mailman.mit.edu/mailman/listinfo/krbdev linking this PR and asking whether they have any insight into building the binaries against preexisting libraries. Just so the next time anyone encounters this stuff there is just the best possible paper trail --- *not* to block this PR on a response.
