From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Mon, 20 Nov 2023 05:08:53 +0000
Message-ID: <265789.rc1398668457@nixpkgs.nixlore.dev>
In-Reply-To: <265789.rc1398187387@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev> <265789.rc1398187387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#discussion_r1398668457
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
> @@ -1,64 +1,77 @@
> [...]
> -    "cryptography"
> -    "protobuf"
> -    "python-dateutil"
> -    "spsdk"
> -    "typing_extensions"
> -  ];
> -
>    # libnitrokey is not propagated to users of the pynitrokey Python package.

Oh I see, I also had the same misunderstanding of what `pythonRelaxDepsHook` does. Now I'm wondering if there's any advantage to curating a list of dependencies to relax or just using `pythonRelaxDeps = true;`
