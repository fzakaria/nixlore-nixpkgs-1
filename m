From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: improve readability of meta using "with lib;"
Date: Sat, 12 Jul 2025 13:19:26 +0000
Message-ID: <373548.c3065385632@nixpkgs.nixlore.dev>
In-Reply-To: <373548@nixpkgs.nixlore.dev>
References: <373548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373548#issuecomment-3065385632
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is what this PR is doing, why closing it?

No, it does the opposite. It **adds** `with lib;` in all meta blocks. You're looking for #373573.
