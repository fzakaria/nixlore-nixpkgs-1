From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] albyhub: 1.17.1 -> 1.17.2
Date: Mon, 16 Jun 2025 15:50:07 +0000
Message-ID: <417082.rc2150340924@nixpkgs.nixlore.dev>
In-Reply-To: <417082.patch.dbec366183a8@nixpkgs.nixlore.dev>
References: <417082@nixpkgs.nixlore.dev> <417082.patch.dbec366183a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417082#discussion_r2150340924
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
> @@ -23,16 +23,16 @@ in
>  
>  buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
while we are there
