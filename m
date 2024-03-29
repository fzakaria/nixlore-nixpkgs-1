From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Fri, 29 Mar 2024 17:35:18 +0000
Message-ID: <293107.rc1544721772@nixpkgs.nixlore.dev>
In-Reply-To: <293107.patch.982c5169b41b@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.patch.982c5169b41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1544721772
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  propagatedBuildInputs = [
> +    cloudpickle
> +    jinja2
> +    psutil
> +    pynvml
> +    rich
> +  ];
> +

needed for darwin tests to pass in the sandbox (not sure why this isn't a default setting, but that is a separate issue).
```suggestion
  __darwinAllowLocalNetworking = true;
```
