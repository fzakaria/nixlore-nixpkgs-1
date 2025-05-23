From: "guilledk" <guilledk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: `enableDebug` optional argument to CPython to enable `"--with-pydebug"` during build
Date: Fri, 23 May 2025 01:00:40 +0000
Message-ID: <409943.c2902977364@nixpkgs.nixlore.dev>
In-Reply-To: <409943@nixpkgs.nixlore.dev>
References: <409943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409943#issuecomment-2902977364
X-GitHub-Login: guilledk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok makes sense, can we keep the `enableDebug` argument on the `cpython/default.nix`? then people can use `.override` in shells?
