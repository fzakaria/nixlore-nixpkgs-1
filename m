From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 06 May 2025 07:12:25 +0000
Message-ID: <397658.rc2074857482@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2074857482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,232 @@
> [...]
> +    dask
> +    requests
> +    matplotlib
> +    pyqtgraph
> +    notebook
> +    plotly
> +    rpclib
> +    passthru.cvode

@tmplt I'm sorry that I've missed this in the previous reviews, but this is small yet important:

```suggestion
    fmpy.passthru.cvode
```

This way, it'll be easier to override `cvode` for a custom fmpy build.
