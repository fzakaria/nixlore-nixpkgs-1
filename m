From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: implement --transfer-mode flag
Date: Tue, 20 May 2025 18:41:55 +0000
Message-ID: <404789.c2895461781@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789#issuecomment-2895461781
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ettom let me confirm, does this use case works in `nixos-rebuild`? Because AFAIK it also does activation directly via the target host.

Otherwise if it does not, I am trying to avoid adding new features to `nixos-rebuild-ng` that didn't exist before in `nixos-rebuild` so I will probably close this PR. In this pre-25.05, the focus was more to bring `nixos-rebuild-ng` to feature parity with `nixos-rebuild` so we can use `nixos-rebuild-ng` as the default one for 25.11 cycle.

So I will probably not focus on fixing this, but PRs are welcome to implement your use case.
