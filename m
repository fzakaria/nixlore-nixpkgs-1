From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Fri, 18 Apr 2025 20:42:20 +0000
Message-ID: <398653.rc2051098502@nixpkgs.nixlore.dev>
In-Reply-To: <398653.rc2051089001@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.rc2051089001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2051098502
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocl/setup-hook.sh b/pkgs/by-name/po/pocl/setup-hook.sh
> @@ -0,0 +1,7 @@
> +preCheckHooks+=('setupOpenclCheck')
> +preInstallCheckHooks+=('setupOpenclCheck')
> +
> +setupOpenclCheck () {

setupPoclCheck is better. Once there are alternative opencl backends, i would like to create a standalone openclCheckPhaseHook.
