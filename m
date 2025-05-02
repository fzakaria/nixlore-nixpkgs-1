From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {kubernetes,kubectl}: 1.32.3 -> 1.33.0
Date: Fri, 02 May 2025 15:11:52 +0000
Message-ID: <403614.rc2071758721@nixpkgs.nixlore.dev>
In-Reply-To: <403614.patch.f0936d4e975b@nixpkgs.nixlore.dev>
References: <403614@nixpkgs.nixlore.dev> <403614.patch.f0936d4e975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403614#discussion_r2071758721
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -21,13 +22,13 @@
>  
>  buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
