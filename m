From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Tue, 07 May 2024 12:04:15 +0000
Message-ID: <309585.c2098248206@nixpkgs.nixlore.dev>
In-Reply-To: <309585@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#issuecomment-2098248206
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's all that many tools which require steam-specific things. I'd be in favour of adding options for the one or two tools which actually need this. I honestly can't think of much else than `protontricks`.

As a general rule, one should never pollute the global namespace with env vars that only concern a handful of programs.

As an escape hatch, you can also always run the tool inside steam-run.
