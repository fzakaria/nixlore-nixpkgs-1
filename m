From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: don't use `services.postgresql.initialScript` in setup example
Date: Wed, 10 Apr 2024 16:27:28 +0000
Message-ID: <302586.c2047995985@nixpkgs.nixlore.dev>
In-Reply-To: <302586@nixpkgs.nixlore.dev>
References: <302586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302586#issuecomment-2047995985
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use ExecStartPre now to setup the database in our config, is this maybe something we also want to do in the upstream nixos module?
https://git.clan.lol/clan/clan-core/pulls/1108/files line 69
