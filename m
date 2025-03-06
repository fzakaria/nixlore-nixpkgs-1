From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 18:06:48 +0000
Message-ID: <371906.rc1983834778@nixpkgs.nixlore.dev>
In-Reply-To: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983834778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +        x86_64-linux = "sha256-7NsGcogpLE9sTbaG3M0I72dp4z1r5MaJ6tzCbHHDnac=";
> +        aarch64-linux = "sha256-HJWsWhkF+Eq24vZHcLWFCj/qxpx5Jc+dstlE1MCr4Iw=";
> +      }
> +      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +  };
> +  disallowedRequisites = [ offlineCache ];
> +  vendorHash = "sha256-ZcNOI5/Fs7/U8/re89YpJ3qlMaQStLrrNHXiHuBQwQk=";
> +  proxyVendor = true;

```suggestion

  disallowedRequisites = [ offlineCache ];
  proxyVendor = true;
  vendorHash = "sha256-ZcNOI5/Fs7/U8/re89YpJ3qlMaQStLrrNHXiHuBQwQk=";

```
