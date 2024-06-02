From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darling: fails to operate correctly if installed using nix-shell
Date: Sun, 02 Jun 2024 07:37:48 +0000
Message-ID: <316584.c2143735143@nixpkgs.nixlore.dev>
In-Reply-To: <316584@nixpkgs.nixlore.dev>
References: <316584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316584#issuecomment-2143735143
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this is an upstream limitation that can't be easily fixed on our end. SUID binaries cannot exist in the Nix store so we need to deploy the wrapper during system profile activation.
