From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libserdes: link with libc++ libc++abi; fix darwin build
Date: Tue, 28 Nov 2023 14:02:19 +0000
Message-ID: <270605.c1829906488@nixpkgs.nixlore.dev>
In-Reply-To: <270605@nixpkgs.nixlore.dev>
References: <270605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270605#issuecomment-1829906488
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 270605` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> `nixpkgs-review` posted no results 🤷🏻, but all of the packages build fine on x86_64-linux.

this is expected as this has no effect for the x64 linux derivation. i neglected to mention darwin in the PR title, fixed.
