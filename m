From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.4.1 -> 1.4.2
Date: Sun, 12 May 2024 08:35:44 +0000
Message-ID: <310801.c2106167596@nixpkgs.nixlore.dev>
In-Reply-To: <310801@nixpkgs.nixlore.dev>
References: <310801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310801#issuecomment-2106167596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we have libbpf 1.4.0 -> 1.4.1 in staging it makes sense to get this in too before the staging merge to avoid rebuilding half the world immediately (I guess?)

Nit: this argument doesn't work, because the world rebuilds all the time on staging and you've already missed PR #309297 anyway (so they won't be together).
