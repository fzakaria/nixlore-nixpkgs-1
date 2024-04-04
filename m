From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 04 Apr 2024 15:37:02 +0000
Message-ID: <301416.rc1551937529@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1551569520@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1551569520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1551937529
X-GitHub-Login: SomeoneSerge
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

> the binaries in the cross-compilation version of the CUDA Toolkit are different from those offered in the redistributables

We can also literally look at the diffoscope to see if that's the case (not a legal advise xDDD)
