From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monaspace: fails to install properly on nixos
Date: Mon, 30 Jun 2025 09:38:26 +0000
Message-ID: <418809.c3018474490@nixpkgs.nixlore.dev>
In-Reply-To: <418809@nixpkgs.nixlore.dev>
References: <418809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418809#issuecomment-3018474490
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to reproduce this either on my system (25.05 at `b2485d56967598da068b5a6946dadda8bfcbcd37`) or building a VM using the same commit you mentioned (`ee930f9755f58096ac6e8ca94a1887e0534e2d81`).

Could you have forgotten to do a rebuild, or done a `nixos-rebuild test` and restarted?
