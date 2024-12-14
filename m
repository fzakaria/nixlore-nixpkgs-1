From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: add missing `x2t.js`
Date: Sat, 14 Dec 2024 10:21:13 +0000
Message-ID: <365126.rc1885015234@nixpkgs.nixlore.dev>
In-Reply-To: <365126.patch.d667d349bb5e@nixpkgs.nixlore.dev>
References: <365126@nixpkgs.nixlore.dev> <365126.patch.d667d349bb5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365126#discussion_r1885015234
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -59,6 +61,17 @@ let
>      }
>    ];
>  
> +  x2t_version = "v7.3+1";

(gmrbl github doesn't allow commenting outside of context)

^ v7 a few lines above should probably b updated to e1267803 as well (current version as of 2024.9.1)

And we'll need to add a test that checks these versions are in sync probably, it's too easy to not notice :/
