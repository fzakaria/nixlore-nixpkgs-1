From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.addMetaAttrs: use overrideAttrs when available
Date: Wed, 09 Jul 2025 04:37:22 +0000
Message-ID: <423615.r2999935065@nixpkgs.nixlore.dev>
In-Reply-To: <423615@nixpkgs.nixlore.dev>
References: <423615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423615#pullrequestreview-2999935065
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This technique is identical to that used [in readTree](https://github.com/tvlfyi/kit/blob/bb31d26373bcdd2f593ab62340863eba428a75c6/readTree/default.nix#L69-L78), which has been serving me well in Discord's monorepo for over a year now. The only issue we have with readTree is the interaction with addMetaAttrs, which this PR fixes.

Reviewed-by: andrewhamon <andrewhamon@users.noreply.github.com>
