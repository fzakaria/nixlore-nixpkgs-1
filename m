From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Fri, 02 Feb 2024 11:03:08 +0000
Message-ID: <283123.c1923573979@nixpkgs.nixlore.dev>
In-Reply-To: <283123@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#issuecomment-1923573979
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found `newScope` beeing used in other `*Packages` like `ocamlPackages`. `lib.makeScopeWithSplicing` is new to me. I'll have a look and try it.

Thanks
