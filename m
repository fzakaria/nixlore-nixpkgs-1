From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update cross-compilation.chapter.md
Date: Mon, 30 Jun 2025 20:09:48 +0000
Message-ID: <420549.c3020544427@nixpkgs.nixlore.dev>
In-Reply-To: <420549@nixpkgs.nixlore.dev>
References: <420549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420549#issuecomment-3020544427
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there was discussion over the glibc target triple in [the original PR for these docs](https://github.com/NixOS/nixpkgs/pull/166991#discussion_r841844677).

`(bar, bar, *)` glibc does raise an eyebrow, because that would represent a derivation that the build machine may be incapable of realizing. i expect you're right in changing this to `(foo, bar, *)`.

tagging @Ericson2314 to confirm or advise, per your involvement in the original docs here.
