From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qvge: 0.6.3 -> 0.6.3-unstable-2024-04-08
Date: Fri, 04 Apr 2025 16:41:40 +0000
Message-ID: <396000.rc2029133104@nixpkgs.nixlore.dev>
In-Reply-To: <396000.patch.651ceef8830b@nixpkgs.nixlore.dev>
References: <396000@nixpkgs.nixlore.dev> <396000.patch.651ceef8830b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396000#discussion_r2029133104
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qvge/default.nix b/pkgs/applications/graphics/qvge/default.nix
> @@ -12,13 +12,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "qvge";
> -  version = "0.6.3";
> +  version = "0.6.3-untagged-2024-01-08";

```suggestion
  version = "0.6.3-unstable-2024-04-08";
```
See https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
