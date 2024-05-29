From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Wed, 29 May 2024 09:41:55 +0000
Message-ID: <295155.r2084886165@nixpkgs.nixlore.dev>
In-Reply-To: <295155@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#pullrequestreview-2084886165
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

@nixos/nixos-release-managers #303285: 
we want to backport this to 24.05 before release. This is technically a breaking change since `hareHook` is now to be used instead of `hare` when building hare packages, but the hare ecosystem is still quite small, and backporting will massively reduce maintenance burden. I defer the backport decision to you, can you give us the go-ahead? 

The non-breaking change alternative is to wrap `${hare}/bin/hare`, which this PR tries to avoid

_(since i find `@`ing teams to rarely work: @wegank @Mic92)_

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
