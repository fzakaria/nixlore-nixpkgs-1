From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Add meta.mainProgram
Date: Tue, 30 Jul 2024 19:03:23 +0000
Message-ID: <330210.c2259017575@nixpkgs.nixlore.dev>
In-Reply-To: <330210@nixpkgs.nixlore.dev>
References: <330210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330210#issuecomment-2259017575
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not 100% sure whether mainProgram is fully applicable to LibreOffice

I don't think it is; revert PR in #331143.
We should probably open the possibility of using `null` to explicitly indicate that mainProgram is inappropriate for a package.

Btw, one can always use `lib.getExe'` to select specific binaries...
