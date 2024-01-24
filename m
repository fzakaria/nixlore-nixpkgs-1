From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 24 Jan 2024 02:14:40 +0000
Message-ID: <264621.c1907235537@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1907235537
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I haven't check this before an update 😒 I am currently rebuilding it.

If you don't want to build irrelevant things from source, use my other branch with the same name but add "-cp" at the end. It has a single cherry picked commit to fix the merge conflict, instead of pulling the very latest staging like my PR does
