From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Tue, 13 Aug 2024 04:16:47 +0000
Message-ID: <334286.c2285308518@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2285308518
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 It looks like you're using nixfmt classic, not the RFC styled one. If you enter the `nix-shell` (which the error does mention btw :P), you'll have the right pinned version available.
