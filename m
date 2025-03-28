From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] omnom: 0-unstable-2024-11-20 -> 0.3.0
Date: Fri, 28 Mar 2025 07:16:57 +0000
Message-ID: <393904.rc2018046049@nixpkgs.nixlore.dev>
In-Reply-To: <393904.patch.4381ffcbb098@nixpkgs.nixlore.dev>
References: <393904@nixpkgs.nixlore.dev> <393904.patch.4381ffcbb098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393904#discussion_r2018046049
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
> @@ -11,13 +11,13 @@
>  
>  buildGoModule rec {

`buildGoModule` now supports `finalAttrs`, which is better than using `rec`:

```suggestion
buildGoModule (finalAttrs: {
```
