From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.withPackages: do not override .out, .all attributes
Date: Sun, 31 Mar 2024 13:45:58 +0000
Message-ID: <296751.c2028749074@nixpkgs.nixlore.dev>
In-Reply-To: <296751@nixpkgs.nixlore.dev>
References: <296751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296751#issuecomment-2028749074
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be related to nix shell not working?
> 
> ```
>  ➜ nix shell nixpkgs#texliveMedium
> error: path '«unknown»/nix/store/567f3f6bkiwwc9kiys6xnnk67msyvdj3-texlive-2023-env-man' is a symlink
> ```

Oh my, I can't reproduce it on my machine, nixpkgs-unstable darwin. Could that be a nix (intentional) regression? Which nix version is it?

(PS: by the way the man output is a symlink to a directory, surely there is no reason to reject it?)
