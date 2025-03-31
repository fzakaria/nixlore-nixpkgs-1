From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] humility: unstable-2023-11-08-> 0-unstable-2025-02-25
Date: Mon, 31 Mar 2025 14:52:40 +0000
Message-ID: <394104.rc2021209066@nixpkgs.nixlore.dev>
In-Reply-To: <394104.patch.85103c82dd5c@nixpkgs.nixlore.dev>
References: <394104@nixpkgs.nixlore.dev> <394104.patch.85103c82dd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394104#discussion_r2021209066
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/humility/default.nix b/pkgs/development/tools/rust/humility/default.nix
> @@ -12,7 +12,7 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "humility";
> -  version = "unstable-2023-11-08";
> +  version = "unstable-2025-02-25";

```suggestion
  version = "0-unstable-2025-02-25";
```
There is a new policy that all versions must start with a digit
