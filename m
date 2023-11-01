From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix CVE-2023-34059
Date: Wed, 01 Nov 2023 21:50:31 +0000
Message-ID: <264603.rc1379368394@nixpkgs.nixlore.dev>
In-Reply-To: <264603.patch.92aa080fccba@nixpkgs.nixlore.dev>
References: <264603@nixpkgs.nixlore.dev> <264603.patch.92aa080fccba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264603#discussion_r1379368394
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -98,6 +98,13 @@ stdenv.mkDerivation rec {
>        hash = "sha256-KC99LzGcWTXUhtOLQ6UbqxGJ+0Uj4QLWyuRYeGle3a4=";
>        stripLen = 1;
>      })
> +
> +    (fetchpatch {
> +      name = "CVE-2023-34059";

```suggestion
      name = "CVE-2023-34059.patch";
```
