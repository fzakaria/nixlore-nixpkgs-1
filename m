From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Deadlock when building
Date: Tue, 17 Jun 2025 01:03:28 +0000
Message-ID: <417303.c2978601829@nixpkgs.nixlore.dev>
In-Reply-To: <417303@nixpkgs.nixlore.dev>
References: <417303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417303#issuecomment-2978601829
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a deadlock, this was just building nixos-rebuild-ng to re-exec and taking a while (and to be clear, it probably took a while because you are using a dirty tree and it was copying everything to nix store).

I know what this looks like, I've been using nixos-rebuild-ng for a while now. This just didn't print anything for much longer than that.
