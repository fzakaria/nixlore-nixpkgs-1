From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pay-respects: Fails to build on macOS
Date: Tue, 21 Jan 2025 16:35:01 +0000
Message-ID: <375485.c2605217297@nixpkgs.nixlore.dev>
In-Reply-To: <375485@nixpkgs.nixlore.dev>
References: <375485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375485#issuecomment-2605217297
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know. Hydra [has been failing too](https://hydra.nixos.org/build/285594851). I don't have a macOS device, so I can't fix this. Unless the other maintainers (@bloxx12 and @ALameLlama [added in #375054]) can fix this, I'll just add Darwin to `badPlatforms`.
