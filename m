From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sudo-rs: 0.2.5 -> 0.2.6
Date: Wed, 07 May 2025 19:17:32 +0000
Message-ID: <405013.rc2078329997@nixpkgs.nixlore.dev>
In-Reply-To: <405013.patch.7bc3861c8810@nixpkgs.nixlore.dev>
References: <405013@nixpkgs.nixlore.dev> <405013.patch.7bc3861c8810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405013#discussion_r2078329997
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
> @@ -78,13 +82,16 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {

Since you're making a cleanup, let's remove this too.

```suggestion
  meta = {
```
