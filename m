From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests/acme: check consistent account hash
Date: Mon, 03 Jun 2024 08:59:10 +0000
Message-ID: <286999.c2144660362@nixpkgs.nixlore.dev>
In-Reply-To: <286999@nixpkgs.nixlore.dev>
References: <286999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286999#issuecomment-2144660362
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does in fact prevent the regression of recreating your ACME account and recreating all certificates, as noticed in #316608.
