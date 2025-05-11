From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: add sscg to dependencies
Date: Sun, 11 May 2025 22:45:21 +0000
Message-ID: <406288.rc2083640299@nixpkgs.nixlore.dev>
In-Reply-To: <406288.patch.73c8c68a350a@nixpkgs.nixlore.dev>
References: <406288@nixpkgs.nixlore.dev> <406288.patch.73c8c68a350a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406288#discussion_r2083640299
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -168,6 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
>          lib.makeBinPath [
>            coreutils
>            openssl
> +          sscg

[nitpick] Consider sorting the binary path entries alphabetically to keep the order consistent with the dependencies list.
```suggestion
          sscg
          openssl
```
