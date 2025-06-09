From: "ajuch" <ajuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinchflat: use a static user
Date: Mon, 09 Jun 2025 20:11:59 +0000
Message-ID: <415304.r2911230166@nixpkgs.nixlore.dev>
In-Reply-To: <415304@nixpkgs.nixlore.dev>
References: <415304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415304#pullrequestreview-2911230166
X-GitHub-Login: ajuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I had issues with DynamicUser and tried the PR with `nixos-rebuild -I nixpkgs=https://github.com/charludo/nixpkgs/archive/refs/heads/pinchflat-static-user.zip switch`. It worked for me as expected, the specified mediaDir has the configured owner and group and files are written. Can't find anything wrong with the proposed changes, but this is my first review of a nixpkgs PR.

Reviewed-by: ajuch <ajuch@users.noreply.github.com>
