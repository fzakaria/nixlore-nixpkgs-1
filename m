From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Mon, 23 Sep 2024 20:24:05 +0000
Message-ID: <343806.c2369305182@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2369305182
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that's an interesting hypothesis.

For my use with `dwl`, I'm currently using `nixpkgs-master` (so I can use `dwl` v0.7), but I will try overriding Mesa on that.

EDIT: I was too naive. I can't just 'override' Mesa on `dwl` like that.
