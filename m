From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 03 Sep 2024 10:51:42 +0000
Message-ID: <339195.c2326217579@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#issuecomment-2326217579
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luochen1990 `apply` is a function that can be used to _apply_ arbitrary modifications to a (merged) option.

In this instance, I'm suggesting using it to convert from the stringly-typed option to the full-featured module, which would mean not having to worry about handling bare strings in the rest of the module.

EDIT: I'm having trouble finding the documentation for this in the manual, I could have sworn it was explained somewhere in the NixOS manual...
