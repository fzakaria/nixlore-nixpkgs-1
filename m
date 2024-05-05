From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: add `meta.mainProgram`
Date: Sun, 05 May 2024 11:44:34 +0000
Message-ID: <309195.c2094773272@nixpkgs.nixlore.dev>
In-Reply-To: <309195@nixpkgs.nixlore.dev>
References: <309195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309195#issuecomment-2094773272
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The recursion should be removed in favour of `finalAttrs`.

Surely that's best, but a bit too much scope creep. May be better to addressed in some other PR.
