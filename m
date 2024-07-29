From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{mwtypes,mwxml}: drop nose dependency; modernize
Date: Mon, 29 Jul 2024 11:16:59 +0000
Message-ID: <330805.c2255660925@nixpkgs.nixlore.dev>
In-Reply-To: <330805@nixpkgs.nixlore.dev>
References: <330805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330805#issuecomment-2255660925
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for dealing with this.
Regarding the use of unstable versions, I think that we should rather use `fetchPypi`.
