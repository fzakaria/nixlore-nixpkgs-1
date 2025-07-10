From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:03:04 +0000
Message-ID: <402019.rc2197677562@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197677562
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/package.nix b/pkgs/by-name/de/depthai-core/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +      buildPython = true;
> +      enableOpencv = true;
> +      enableExamples = true;
> +      enableTests = true;
> +    };
> +  };
> +in
> +variants

Why not add these to `all-packages.nix` instead?
