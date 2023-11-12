From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Sun, 12 Nov 2023 04:01:16 +0000
Message-ID: <266937.c1806994139@nixpkgs.nixlore.dev>
In-Reply-To: <266937@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#issuecomment-1806994139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most annoying part is that, for not-yet-merged PRs, the `mergeSha` will only exist on github and github will not let you fetch it since it's ephemeral.

But at least this is a step forward.
