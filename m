From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Wed, 28 Aug 2024 21:51:06 +0000
Message-ID: <334924.rc1735329389@nixpkgs.nixlore.dev>
In-Reply-To: <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1735329389
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
> @@ -33,4 +33,5 @@ recurseIntoAttrs {
>      inherit (references) samples;
>    };
>    writeTextFile = callPackage ./write-text-file.nix {};
> +  addTmateBreakpoint = callPackage ./addTmateBreakpoint.nix {};

```suggestion
  manualTesting = dontRecurseIntoAttrs {
    addTmateBreakpoint = callPackage ./addTmateBreakpoint.nix {};
  };
```
