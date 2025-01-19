From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oterm: fix runtime error
Date: Sun, 19 Jan 2025 22:42:50 +0000
Message-ID: <371271.c2601051246@nixpkgs.nixlore.dev>
In-Reply-To: <371271@nixpkgs.nixlore.dev>
References: <371271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371271#issuecomment-2601051246
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium @suhr 

I just squashed the fixup commits.

Also, upstream has just released `0.8.0` and it requires some additional modifications to build (add of python lib `mcp` and update of `pydantic-settings`). I have already prepared these changes in a separate [branch](https://github.com/gaelj/nixpkgs/tree/oterm-0.8.0).

Should I wait until this PR is merged or should I merge `0.8.0` into this branch / PR ?
