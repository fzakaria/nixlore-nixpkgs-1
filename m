From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix `hasNoMaintainers` for missing `maintainers` attr
Date: Mon, 25 Nov 2024 12:52:18 +0000
Message-ID: <357674.c2497941390@nixpkgs.nixlore.dev>
In-Reply-To: <357674@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674#issuecomment-2497941390
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy thanks for the pointer (turns out the correct attr was `outputHash`).

> The only thing to figure out will be trivial builders.

I believe hooks as well, since they're not FODs.
