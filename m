From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.append: Accept string for first argument
Date: Wed, 14 May 2025 02:06:01 +0000
Message-ID: <406887.c2878421159@nixpkgs.nixlore.dev>
In-Reply-To: <406887@nixpkgs.nixlore.dev>
References: <406887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406887#issuecomment-2878421159
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please take a look at https://github.com/NixOS/nixpkgs/tree/master/lib/path, some thought went into this, and I think it might be better to have separate `lib.strings` functions to handle string paths.
