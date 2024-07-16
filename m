From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nix-channel: do not set empty nix-path when disabling channels
Date: Tue, 16 Jul 2024 19:46:46 +0000
Message-ID: <323613.r2181178810@nixpkgs.nixlore.dev>
In-Reply-To: <323613@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613#pullrequestreview-2181178810
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've adjusted the warnings a bit (plus added the infra to make it nice; sorry for the scope creep), and I've done some testing, with the NixOS test as well as manually with a VM.

I think we may have an issue, which is that since recently NixOS sets a `NIX_PATH=nixpkgs=flake:nixpkgs` anyway, which I think is really bad, but that's a separate issue.

This PR is good now! :rocket:

Reviewed-by: roberth <roberth@users.noreply.github.com>
