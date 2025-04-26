From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lixPackageSets.{lix_2_93,git}: init
Date: Sat, 26 Apr 2025 17:19:33 +0000
Message-ID: <398141.rc2061496820@nixpkgs.nixlore.dev>
In-Reply-To: <398141.patch.cf78bf6851f0@nixpkgs.nixlore.dev>
References: <398141@nixpkgs.nixlore.dev> <398141.patch.cf78bf6851f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398141#discussion_r2061496820
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -78,6 +81,9 @@ assert lib.assertMsg (
>    enableStrictLLVMChecks ? true,
>    withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
>    aws-sdk-cpp,
> +  withDtrace ?

please mark a FIXME for macOS also, we have an in flight CL depending on #392918
