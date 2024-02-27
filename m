From: "Korny666" <Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/go: fix eval of `vendorSha256` accesses
Date: Tue, 27 Feb 2024 10:52:17 +0000
Message-ID: <291783.c1966284056@nixpkgs.nixlore.dev>
In-Reply-To: <291783@nixpkgs.nixlore.dev>
References: <291783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291783#issuecomment-1966284056
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still having errors of

Run cat <<EOF
The nixos-* and nixpkgs-* branches are pushed to by the channel
release script and should not be merged into directly.

Please target the equivalent release-* branch or master instead.
Error: Process completed with exit code 1.
