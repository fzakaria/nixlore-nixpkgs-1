From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 13:40:51 +0000
Message-ID: <320502.c2200193760@nixpkgs.nixlore.dev>
In-Reply-To: <320502@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#issuecomment-2200193760
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add:

> meta.changelog = "https://github.com/ablab/spades/blob/v${finalAttrs.version}/changelog.md";
> meta.downloadPage = "https://github.com/ablab/spades";
