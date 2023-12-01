From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberasurecode: ignore strict prototypes on clang; fix darwin
Date: Fri, 01 Dec 2023 01:37:41 +0000
Message-ID: <270137.c1835267962@nixpkgs.nixlore.dev>
In-Reply-To: <270137@nixpkgs.nixlore.dev>
References: <270137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270137#issuecomment-1835267962
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> Also instead of chasing warnings, we should just disable werror.

i agree, code should be written with warnings as errors and distributed with warnings as warnings -- however, in reviews committers have asked to leave warnings as errors and just disable specific warnings, so i have to oblige.

[edit] though can see some points to leaving as errors.
