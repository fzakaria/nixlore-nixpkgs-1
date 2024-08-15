From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Thu, 15 Aug 2024 18:27:33 +0000
Message-ID: <334924.rc1718824747@nixpkgs.nixlore.dev>
In-Reply-To: <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1718824747
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
> @@ -33,4 +33,5 @@ recurseIntoAttrs {
>      inherit (references) samples;
>    };
>    writeTextFile = callPackage ./write-text-file.nix {};
> +  addTmateBreakpoint = callPackage ./addTmateBreakpoint.nix {};

I'm scared of running this test on Hydra / ofBorg / nix.ci / my own machine. Is there a way to prove that this is working that _doesn't_ mean there could be an open connection out?
