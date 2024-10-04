From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnping: unstable-2021-04-04 -> 1.0.0-unstable-2024-02-29
Date: Fri, 04 Oct 2024 08:41:11 +0000
Message-ID: <345951.rc1787373762@nixpkgs.nixlore.dev>
In-Reply-To: <345951.patch.24dd0971dbb9@nixpkgs.nixlore.dev>
References: <345951@nixpkgs.nixlore.dev> <345951.patch.24dd0971dbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345951#discussion_r1787373762
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cnping/default.nix b/pkgs/tools/networking/cnping/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "cnping";
> -  version = "unstable-2021-04-04";
> +  version = "unstable-2024-02-29";

```suggestion
  version = "1.0.0-unstable-2024-02-29";
```
