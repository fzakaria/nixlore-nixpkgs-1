From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert launcher license/distribution issues
Date: Wed, 10 Jan 2024 16:20:33 +0000
Message-ID: <279226.c1885172653@nixpkgs.nixlore.dev>
In-Reply-To: <279226@nixpkgs.nixlore.dev>
References: <279226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279226#issuecomment-1885172653
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I'm a bit unsure if this prohibits us from redistributing the package through nix? Or if it's enough to set the license to unfree?

Setting license to unfree will, by the current general policy, automatically stop Hydra builds and pushing versions linked against the up-to-date stdenvs to the binary cache. So we would not be distributing the source or binaries, only the metadata about how to build. I think we do it for a lot of non-redistributable things already.

(The binary cache would still have the old builds with the unfortunately mislabeled license, though)
