From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: disable documentation search index generation
Date: Sat, 25 Nov 2023 16:56:43 +0000
Message-ID: <269927.c1826376688@nixpkgs.nixlore.dev>
In-Reply-To: <269927@nixpkgs.nixlore.dev>
References: <269927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269927#issuecomment-1826376688
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oof. Is there no other way to do this? Having the docs available locally is ... occasionally useful.

The docs will still be available locally. This PR disables only search index generation, which was added in this commit - https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/6b619dd1b31083a80c54f08bf37e751fd160624b
