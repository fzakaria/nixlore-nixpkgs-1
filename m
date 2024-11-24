From: "so-lar-is" <so-lar-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sun, 24 Nov 2024 20:02:24 +0000
Message-ID: <323617.c2496204818@nixpkgs.nixlore.dev>
In-Reply-To: <323617@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#issuecomment-2496204818
X-GitHub-Login: so-lar-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rigged this up manually now and it seems to work fine. One problem I encountered was when I tried to run it in a nixos-container, where I needed to set the evironment variable `RUN_IN_CONTAINER` to `true` (as it is done in the [Dockerfile](https://github.com/siyuan-note/siyuan/blob/master/Dockerfile#L48)). This could probably be accomplished by checking `config.boot.isContainer` and setting the variable depending on the value.
