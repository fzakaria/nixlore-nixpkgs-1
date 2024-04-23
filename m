From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset` should have a way to filter directories
Date: Tue, 23 Apr 2024 23:25:17 +0000
Message-ID: <271307.c2073647910@nixpkgs.nixlore.dev>
In-Reply-To: <271307@nixpkgs.nixlore.dev>
References: <271307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271307#issuecomment-2073647910
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @infinisil, I've been taking a look at this proposal based on your comments in https://github.com/NixOS/nixpkgs/pull/306371

This basically seems like an even more powerful `fileFilter`, but without as much misuse potential as my proposed change (since it will be obvious to the user that they are recursing through everything if they used `recurseInto = { ... }: true;`). This does indeed strike me as a better solution :)
