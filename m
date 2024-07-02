From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Tue, 02 Jul 2024 12:18:02 +0000
Message-ID: <262124.c2203016028@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2203016028
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed backport label since IIRC backports fail anyway (see https://github.com/NixOS/nixpkgs/pull/321292#issuecomment-2196552808) and it probably makes more sense to backport _all_ merged changes to stable release.
