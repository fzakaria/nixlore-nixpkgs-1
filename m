From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: 2.2.0 -> 2.2.1
Date: Fri, 21 Feb 2025 18:40:42 +0000
Message-ID: <383505.c2675286825@nixpkgs.nixlore.dev>
In-Reply-To: <383505@nixpkgs.nixlore.dev>
References: <383505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383505#issuecomment-2675286825
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run 'nixpkgs#nixpkgs-review' pr 383505`

>--------- Report for 'x86_64-linux' ---------
>1 package built:
>surrealdb

>[nix-shell:~/.cache/nixpkgs-review/pr-383505]$ surreal version
>2.2.1 for linux on x86_64

>--------- Report for 'aarch64-darwin' ---------
>1 package built:
>surrealdb

>[nix-shell:~/.cache/nixpkgs-review/pr-383505-3]$ surreal version
>2.2.1 for macos on aarch64


Looks like its working on linux & aarch64 darwin, I don't have x86 darwin to test. can you tell me the errors you see?
