From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add sublist3r package for subdomain enumeration
Date: Sun, 03 Nov 2024 21:05:30 +0000
Message-ID: <353380.rc1827066224@nixpkgs.nixlore.dev>
In-Reply-To: <353380.patch.998c1ca86381@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev> <353380.patch.998c1ca86381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380#discussion_r1827066224
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sublist3r/package.nix b/pkgs/by-name/su/sublist3r/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  outputs = [ "out" ];
> +
> +  # Specify any additional post-install steps, if needed
> +  postInstall = ''
> +    # If Sublist3r includes any additional files to install, you can handle them here.
> +  '';
> +
> +  # Disable tests if necessary; otherwise, configure `checkPhase` for running tests.

```suggestion
  # Project has no tests
```
