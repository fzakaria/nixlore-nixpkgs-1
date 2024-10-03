From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 15:59:20 +0000
Message-ID: <345940.rc1786480800@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.7746b5817c99@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.7746b5817c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786480800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/ldap.nix b/pkgs/by-name/au/authentik/ldap.nix
> @@ -1,10 +1,14 @@
> [...]
> +{
> +  buildGoModule,
> +  authentik,
> +  go_1_23,
> +}:
>  
> -buildGoModule {
> +buildGoModule.override { go = go_1_23; } {

```suggestion
buildGo123Module {
```
