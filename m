From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: support NIX_SSL_CERT_FILE as an impureEnvVar
Date: Fri, 23 Aug 2024 13:24:45 +0000
Message-ID: <303307.r2257240367@nixpkgs.nixlore.dev>
In-Reply-To: <303307@nixpkgs.nixlore.dev>
References: <303307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303307#pullrequestreview-2257240367
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change seems reasonable - there's some potential for slightly wonky things happening inside a nix-shell, but I have no serious objection and I can't think of any particular circumstances in which that would make much of a difference.

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
