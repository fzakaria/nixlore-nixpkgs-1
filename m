From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: Update gems to latest versions
Date: Wed, 28 May 2025 00:54:39 +0000
Message-ID: <410831.rc2110629922@nixpkgs.nixlore.dev>
In-Reply-To: <410831.rc2110627253@nixpkgs.nixlore.dev>
References: <410831@nixpkgs.nixlore.dev> <410831.rc2110627253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410831#discussion_r2110629922
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxidized/package.nix b/pkgs/by-name/ox/oxidized/package.nix
> @@ -16,7 +16,7 @@ bundlerApp {
>      "oxs"
>    ];
>  
> -  passthru.updateScript = bundlerUpdateScript "oxidized";
> +  passthru.updateScript = bundlerUpdateScript pname;

unless of course overriding the pname is intended to affect the updateScript
