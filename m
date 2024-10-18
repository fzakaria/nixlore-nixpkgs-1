From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix build
Date: Fri, 18 Oct 2024 14:35:29 +0000
Message-ID: <348862.rc1806613320@nixpkgs.nixlore.dev>
In-Reply-To: <348862.patch.d9ce15a36330@nixpkgs.nixlore.dev>
References: <348862@nixpkgs.nixlore.dev> <348862.patch.d9ce15a36330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348862#discussion_r1806613320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix

You don't need to worry about setting HOME especially in checkPhase. We do that in many places and I can't remember it doing something odd. Exporting all the functions is something that would had more impact I think.
