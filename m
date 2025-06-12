From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.4.2 -> 1.5.1
Date: Thu, 12 Jun 2025 07:05:39 +0000
Message-ID: <415552.rc2141879373@nixpkgs.nixlore.dev>
In-Reply-To: <415552.rc2140922412@nixpkgs.nixlore.dev>
References: <415552@nixpkgs.nixlore.dev> <415552.rc2140922412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415552#discussion_r2141879373
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
> @@ -31,7 +31,6 @@ buildGoModule (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"

-s implies -w, the binary is exactly the same with or without this change:

```
94f11a77a8afbe244c34c833b99d4de8dc774afbefeb37f599719c1bb7d8d59e  /nix/store/9c8169i8rxnjj926n1qjbipj95r2l70w-open-policy-agent-1.5.1/bin/opa
94f11a77a8afbe244c34c833b99d4de8dc774afbefeb37f599719c1bb7d8d59e  /nix/store/d34wyhzk9yrwvak04fif0vvhh0bjm34v-open-policy-agent-1.5.1/bin/opa
```
