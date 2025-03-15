From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Sat, 15 Mar 2025 15:44:32 +0000
Message-ID: <364135.c2726749006@nixpkgs.nixlore.dev>
In-Reply-To: <364135@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#issuecomment-2726749006
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @FliegendeWurst! 🎉 

> Ideally there would be 3 commits:
>     * `maintainers: add charludo`
>     * `pinchflat: init at 2025.3.6`
>     * `nixos/pinchflat: init`

Done

> Does upstream only support x86_64?

I've also added the other targets to the pkg and in the postBuild hook, but as stated above, have no way of testing if everything works correctly myself.
