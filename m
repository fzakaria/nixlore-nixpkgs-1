From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Tue, 09 Apr 2024 00:49:04 +0000
Message-ID: <301416.rc1556673570@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1551569520@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1551569520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1556673570
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/ON-CROSS-COMPILATION.md b/pkgs/development/cuda-modules/ON-CROSS-COMPILATION.md
> @@ -0,0 +1,94 @@
> [...]
> +benefits, only drawbacks, to using or maintaining the CUDA Toolkit runfile
> +installer in Nixpkgs.
> +
> +### Problem
> +
> +As the only way to cross-compile CUDA software, further work on
> +cross-compilation would necessitate packaging the Debian CUDA Toolkit installers
> +-- a highly non-trivial task. Beyond the difficulties inherent in repackaging a

Thanks for this feedback @kmittman! How would you recommend best approaching cross compilation with the redistributable packages? Shall we copy `targets/` things from the CUDA toolkit package then?
