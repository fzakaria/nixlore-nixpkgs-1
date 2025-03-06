From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-scatter: init at 2.1.2
Date: Thu, 06 Mar 2025 01:42:40 +0000
Message-ID: <387413.rc1982437488@nixpkgs.nixlore.dev>
In-Reply-To: <387413.patch.110b0aa09b26@nixpkgs.nixlore.dev>
References: <387413@nixpkgs.nixlore.dev> <387413.patch.110b0aa09b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387413#discussion_r1982437488
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-scatter/default.nix b/pkgs/development/python-modules/torch-scatter/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dependencies = [ torch ];
> +
> +  pythonImportsCheck = [ "torch_scatter" ];
> +
> +  meta = with lib; {
> +    description = "PyTorch Extension Library of Optimized Scatter Operations";
> +    homepage = "https://github.com/rusty1s/pytorch_scatter";
> +    license = licenses.mit;

add yourself as a maintainer or find a willing adopter
