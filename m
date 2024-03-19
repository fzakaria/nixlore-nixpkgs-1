From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.6.2 -> 1.7.1
Date: Tue, 19 Mar 2024 06:34:49 +0000
Message-ID: <296653.rc1529806676@nixpkgs.nixlore.dev>
In-Reply-To: <296653.rc1527571665@nixpkgs.nixlore.dev>
References: <296653@nixpkgs.nixlore.dev> <296653.rc1527571665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296653#discussion_r1529806676
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix

Well this seems like a mistake, I can't imagine a single reason they'd need `nvidia-smi` in the build environment
