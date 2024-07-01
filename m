From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove --preserve-env in sudo
Date: Mon, 01 Jul 2024 18:04:09 +0000
Message-ID: <321771.c2200731107@nixpkgs.nixlore.dev>
In-Reply-To: <321771@nixpkgs.nixlore.dev>
References: <321771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321771#issuecomment-2200731107
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I tested this PR on my server. Directly setting env variables as the first attempt tried is also not implemented (`warning: CLI-level env var list has not yet been implemented and will be ignored`). Instead, I call env, which is always available and provides this feature.

I didn't think about `OC_PASS` being exposed, I dropped it, matching the last conclusion from you all.
