From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: add symbolic to packageOverrides
Date: Sun, 20 Apr 2025 02:53:32 +0000
Message-ID: <400159.rc2051621602@nixpkgs.nixlore.dev>
In-Reply-To: <400159.patch.330b4b942ef4@nixpkgs.nixlore.dev>
References: <400159@nixpkgs.nixlore.dev> <400159.patch.330b4b942ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400159#discussion_r2051621602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
> @@ -12,7 +14,24 @@ let
>    python = python313.override {
>      packageOverrides = final: prev: {

```suggestion
    self = python;
    packageOverrides = final: prev: {
```
