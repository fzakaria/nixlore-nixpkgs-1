From: "matteo4375" <matteo4375@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Fri, 12 Jul 2024 14:53:40 +0000
Message-ID: <326374.c2225765028@nixpkgs.nixlore.dev>
In-Reply-To: <326374@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#issuecomment-2225765028
X-GitHub-Login: matteo4375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa
The minecraft launcher auto updates to `~/.minecraft/launcher` which can’t be patched. The only way to change that behaviour is to change the location of the entire .minecraft folder but that changes the path for saves, mods etc. But even if you change the location of the .minecraft folder you still wont be able to patch it because it is downloaded at run time.
