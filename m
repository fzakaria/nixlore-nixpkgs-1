From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdbook: 0.4.37 -> 0.4.40
Date: Thu, 04 Jul 2024 07:01:17 +0000
Message-ID: <324432.c2208257822@nixpkgs.nixlore.dev>
In-Reply-To: <324432@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432#issuecomment-2208257822
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff looks good, but there are two unrelated changes in one commit: One for updating the package, one for formatting the expression.

You mean removing the `rec`/`with`s?

I can split them out. I can also move it to `pkgs/by-name` seeing that I am already modifying it.
