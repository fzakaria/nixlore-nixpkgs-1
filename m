From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: drop default encryption key and nonce
Date: Wed, 26 Jun 2024 23:20:35 +0000
Message-ID: <322585.c2192776038@nixpkgs.nixlore.dev>
In-Reply-To: <322585@nixpkgs.nixlore.dev>
References: <322585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322585#issuecomment-2192776038
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the whole configuration is passed via `json_decode('${builtins.toJSON cfg.config}', true)`, there's no direct way round, and I'm not at all sure that rewriting it with an `mkConfigFile` containing special handling for paths won't create more regression...
