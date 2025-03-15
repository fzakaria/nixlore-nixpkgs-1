From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restate: 1.1.6 -> 1.2.1
Date: Sat, 15 Mar 2025 14:25:27 +0000
Message-ID: <382395.rc1996873151@nixpkgs.nixlore.dev>
In-Reply-To: <382395.patch.77ae9cec3114@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev> <382395.patch.77ae9cec3114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395#discussion_r1996873151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -94,6 +93,11 @@ rustPlatform.buildRustPackage rec {
>    versionCheckProgramArg = [ "--version" ];
>    doInstallCheck = true;
>  
> +  checkFlags = [
> +    "--skip replicated_loglet"
> +    "--skip fast_forward_over_trim_gap"

```suggestion
    "--skip=replicated_loglet"
    "--skip=fast_forward_over_trim_gap"
```
nit
