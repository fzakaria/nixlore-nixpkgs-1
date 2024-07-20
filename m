From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rinutils: 0.10.2 -> 0.10.3
Date: Sat, 20 Jul 2024 03:45:45 +0000
Message-ID: <327993.c2240898476@nixpkgs.nixlore.dev>
In-Reply-To: <327993@nixpkgs.nixlore.dev>
References: <327993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327993#issuecomment-2240898476
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second bullet _lightly_ encourages manual migration in case of version bump.

>  Manual migrations should only be lightly encouraged if the relevant code is being worked on anyways. For example with a package update or refactoring.

You are free to not do it if you do not want. 

But I can cite a small advantage: 

Recently we configured a merge bot. It has a very limited scope, but an RFC is being worked on.
The bot can merge pull requests from Ryanbot, given that they are in the by-name hierarchy.

By the way, the bot can be invoked by the command 

`@NixOS/nixpkgs-merge-bot merge`

in a single message.
