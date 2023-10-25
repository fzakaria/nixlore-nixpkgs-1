From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Wed, 25 Oct 2023 12:58:29 +0000
Message-ID: <262080.c1779220992@nixpkgs.nixlore.dev>
In-Reply-To: <262080@nixpkgs.nixlore.dev>
References: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1779220992
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu See https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1776123277.

But depending on the reproducer this either introduces or fixes the issue. My current hypothesis is that the real issue is #262775 and the glibc update just shuffles things around a bit to make it work/fail depending on the circumstance.
