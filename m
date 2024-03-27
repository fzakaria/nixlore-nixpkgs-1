From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.binutils: properly handle cctools-llvm
Date: Wed, 27 Mar 2024 21:10:02 +0000
Message-ID: <297290.r1964783518@nixpkgs.nixlore.dev>
In-Reply-To: <297290@nixpkgs.nixlore.dev>
References: <297290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297290#pullrequestreview-1964783518
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

change seems fine. nested optionalStrings is unfortunate.

looking over the comments it seems like some of these steps are outdated. not being able to handle `movq %rbp, %xmm0` is just weird.

Reviewed-by: ghost <ghost@users.noreply.github.com>
