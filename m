From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 29 Jun 2024 17:30:19 +0000
Message-ID: <272380.c2198269986@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2198269986
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have trouble building `fastddsgen`.

Running `nix build .#fastddsgen` fails due to missing `org.antlr:antlr4:4.13.0` ([full log](https://gist.github.com/wentasah/d03ada056ae1d291ec4ff9827d5c0293)). I guess that's because this is a dependency from `idl-parser` git submodule, which somehow doesn't propagate to `deps.json`. @chayleaf  Can you give me some hints how to fix that?
