From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Sun, 20 Oct 2024 20:27:13 +0000
Message-ID: <309025.c2425206185@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2425206185
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.  ofborg should have run that test, since it's linked in the openssh derivations' `passthru.tests`, so I hadn't manually rerun it.  (And when manually testing the warning, I didn't exercise the case where `AuthenticationMethods` is undefined)

Sorry about that, I'll write a fixed version momentarily.
