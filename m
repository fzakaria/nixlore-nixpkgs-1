From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openems: unstable-2020-02-15 -> 0.0.36
Date: Mon, 04 Dec 2023 02:24:29 +0000
Message-ID: <266961.rc1413302198@nixpkgs.nixlore.dev>
In-Reply-To: <266961.patch.4803b4b51775@nixpkgs.nixlore.dev>
References: <266961@nixpkgs.nixlore.dev> <266961.patch.4803b4b51775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266961#discussion_r1413302198
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openems/default.nix b/pkgs/applications/science/electronics/openems/default.nix
> @@ -20,13 +20,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "openems";
> -  version = "unstable-2020-02-15";
> +  version = "v0.0.36";

```suggestion
  version = "0.0.36";
```
