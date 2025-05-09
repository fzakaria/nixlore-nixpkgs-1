From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Fri, 09 May 2025 13:32:20 +0000
Message-ID: <401751.rc2081700362@nixpkgs.nixlore.dev>
In-Reply-To: <401751.r2828375144@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev> <401751.r2828375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#discussion_r2081700362
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/base-modules.nix b/nixos/modules/base-modules.nix
> @@ -0,0 +1,187 @@
> +[

This could be a module instead.

```suggestion
{ imports = [
```
