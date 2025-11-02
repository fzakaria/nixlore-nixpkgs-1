From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 12:32:04 +0000
Message-ID: <401937.rc2484792102@nixpkgs.nixlore.dev>
In-Reply-To: <401937.patch.099cd0e1fbb2@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev> <401937.patch.099cd0e1fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#discussion_r2484792102
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/incus_machine.py b/nixos/tests/incus/incus_machine.py
> @@ -0,0 +1,92 @@
> +import json
> +
> +
> +class IncusMachine(Machine):

It would be clearer if you called this IncusHost (as opposed to guest).
