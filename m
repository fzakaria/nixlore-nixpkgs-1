From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stegsolve: 1.3 -> 1.3.1
Date: Tue, 13 Jan 2026 23:07:20 +0000
Message-ID: <385223.rc2688405268@nixpkgs.nixlore.dev>
In-Reply-To: <385223.patch.e12ca1b0a8be@nixpkgs.nixlore.dev>
References: <385223@nixpkgs.nixlore.dev> <385223.patch.e12ca1b0a8be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385223#discussion_r2688405268
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stegsolve/package.nix b/pkgs/by-name/st/stegsolve/package.nix
> @@ -1,63 +1,70 @@
> [...]
> -    })
> -  ];
> -
>    nativeBuildInputs = [
>      makeWrapper
>      copyDesktopItems
>    ];
> +  buildInputs = [ jdk ];

please move this to nativeBuildInputs
