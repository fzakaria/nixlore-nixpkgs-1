From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Fri, 18 Apr 2025 20:30:55 +0000
Message-ID: <398653.rc2051089001@nixpkgs.nixlore.dev>
In-Reply-To: <398653.patch.80d7975dd7e0@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.patch.80d7975dd7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2051089001
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocl/setup-hook.sh b/pkgs/by-name/po/pocl/setup-hook.sh
> @@ -0,0 +1,7 @@
> +preCheckHooks+=('setupOpenclCheck')
> +preInstallCheckHooks+=('setupOpenclCheck')
> +
> +setupOpenclCheck () {

Should it be named `setupPoclCheck`?
