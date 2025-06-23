From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffsubsync: remove future dependency
Date: Mon, 23 Jun 2025 13:46:45 +0000
Message-ID: <418968.rc2161681826@nixpkgs.nixlore.dev>
In-Reply-To: <418968.patch.3c1b4354271e@nixpkgs.nixlore.dev>
References: <418968@nixpkgs.nixlore.dev> <418968.patch.3c1b4354271e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418968#discussion_r2161681826
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
> @@ -36,10 +37,17 @@ python3.pkgs.buildPythonApplication rec {
>      webrtcvad
>    ];
>  
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
```
