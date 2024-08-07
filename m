From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] casadi: init at 3.6.6
Date: Wed, 07 Aug 2024 19:22:14 +0000
Message-ID: <331343.rc1707733298@nixpkgs.nixlore.dev>
In-Reply-To: <331343.patch.8b807a89ffbe@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev> <331343.patch.8b807a89ffbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343#discussion_r1707733298
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/Simple-Robotics/proxsuite/pull/334/commits/878337c6284c9fd73b19f1f80d5fa802def8cdc6.patch";
> +      hash = "sha256-+HWYHLGtygjlvjM+FSD9WFDIwO+qPLlzci+7q42bo0I=";
> +    })
> +    # Allow use of system pybind11
> +    # upstream will move to nanobind for next release, so this can be dismissed
> +    (fetchpatch {
> +      url = "https://github.com/Simple-Robotics/proxsuite/pull/337/commits/725d8bd31e584ed4dfdf75f78e0b8f46d5b4918f.patch";

404ed
