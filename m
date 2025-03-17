From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maple-mono: 6.4 -> 7.0
Date: Mon, 17 Mar 2025 19:15:31 +0000
Message-ID: <390400.rc1999458038@nixpkgs.nixlore.dev>
In-Reply-To: <390400.patch.24b628091c53@nixpkgs.nixlore.dev>
References: <390400@nixpkgs.nixlore.dev> <390400.patch.24b628091c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390400#discussion_r1999458038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -938,6 +938,10 @@ mapAliases {
>    mariadb-client = hiPrio mariadb.client; #added 2019.07.28
>    maligned = throw "maligned was deprecated upstream in favor of x/tools/go/analysis/passes/fieldalignment"; # Added 20204-08-24
>    manicode = throw "manicode has been renamed to codebuff"; # Added 2024-12-10
> +  maple-mono-SC-NF = throw "maple-mono-SC-NF is superseded with maple-mono-NF-CN";

```suggestion
  maple-mono-SC-NF = throw "maple-mono-SC-NF is superseded by maple-mono-NF-CN";
```
