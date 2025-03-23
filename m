From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Sun, 23 Mar 2025 19:09:41 +0000
Message-ID: <391748.c2746371847@nixpkgs.nixlore.dev>
In-Reply-To: <391748@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#issuecomment-2746371847
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we won't merge this PR as long as the syntax error is present?
I am currently trying to fix it using FHS envs. Maybe someone can run `nix run github:arunoruto/flake#copilot-language-server -L -- --version` and tell me if the output is as expected?
