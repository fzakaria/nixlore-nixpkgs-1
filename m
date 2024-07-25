From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Thu, 25 Jul 2024 15:54:11 +0000
Message-ID: <329928.rc1691713872@nixpkgs.nixlore.dev>
In-Reply-To: <329928.rc1691687084@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.rc1691687084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r1691713872
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplification/default.nix b/pkgs/development/python-modules/simplification/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = ''
> +      Very fast Python line simplification using either the RDP or
> +      Visvalingam-Whyatt algorithm implemented in Rust
> +    '';

Then just put it in one line. There's no line length limit.
