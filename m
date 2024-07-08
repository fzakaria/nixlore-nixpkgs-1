From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: fix fish completions
Date: Mon, 08 Jul 2024 03:23:49 +0000
Message-ID: <325383.c2212915610@nixpkgs.nixlore.dev>
In-Reply-To: <325383@nixpkgs.nixlore.dev>
References: <325383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325383#issuecomment-2212915610
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It currently only works for me if python3 is globally installed, otherwise I get the following error:
>
>  fastfetch -The program 'python3' is currently not installed. It is provided by

Hmm.. not sure what in my config has added python to my global path. But, I do see it referenced in the fish completion https://github.com/fastfetch-cli/fastfetch/blob/4f70c16d636c308e8fbafcfddb5ee30ae0163a6b/completions/fastfetch.fish#L101.

https://github.com/NixOS/nixpkgs/assets/1778670/7c28d04d-797a-495f-9a61-dbebd511cd09
