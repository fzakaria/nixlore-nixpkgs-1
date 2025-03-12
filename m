From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnf5: 5.2.10.0 -> 5.2.11.0
Date: Wed, 12 Mar 2025 13:17:05 +0000
Message-ID: <389177.rc1991481779@nixpkgs.nixlore.dev>
In-Reply-To: <389177.patch.071239d74f23@nixpkgs.nixlore.dev>
References: <389177@nixpkgs.nixlore.dev> <389177.patch.071239d74f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389177#discussion_r1991481779
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnf5/package.nix b/pkgs/by-name/dn/dnf5/package.nix
> @@ -44,9 +45,18 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "rpm-software-management";
>      repo = "dnf5";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
while you're at it
