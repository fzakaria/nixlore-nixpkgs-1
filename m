From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] azure-cli: 2.74.0 -> 2.75.0
Date: Tue, 01 Jul 2025 10:37:47 +0000
Message-ID: <421401.c3023306490@nixpkgs.nixlore.dev>
In-Reply-To: <421401@nixpkgs.nixlore.dev>
References: <421401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421401#issuecomment-3023306490
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you suggest doing? Merge as is?

I dropped that datalake-store upgrade for now. Looks like azure-cli works with the old version, too, at a first glance. Will open a separate PR with that bump.
