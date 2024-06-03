From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Mon, 03 Jun 2024 14:50:11 +0000
Message-ID: <316934.c2145402559@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2145402559
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that we shouldn't deviate too much from upstream, but we could alternatively move those defaults to something like [`profiles/hardened.nix`](https://github.com/NixOS/nixpkgs/blob/c5b6c986b3c071de25a192be7989e1fbb9e9fef9/nixos/modules/profiles/hardened.nix) or even a dedicated module for people to opt-in.
