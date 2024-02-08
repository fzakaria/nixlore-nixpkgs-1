From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Thu, 08 Feb 2024 21:42:44 +0000
Message-ID: <286172.c1934979417@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1934979417
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I just tried to replace the `http` client/federation listener with a UDS (it's reverse-proxied by nginx anyways) and this fails with `error: value is null while a Boolean was expected` while evaluating `matrix-synapse-register_new_matrix_user`.

:scream: 

Two new options lead me into the shittiest rabbit holes in a long time. It's barely funny anymore.
