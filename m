From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencamlib: init at 2023.01.11, and use in freecad
Date: Sun, 20 Apr 2025 14:56:13 +0000
Message-ID: <400063.rc2051741884@nixpkgs.nixlore.dev>
In-Reply-To: <400063.patch.b3c14f245671@nixpkgs.nixlore.dev>
References: <400063@nixpkgs.nixlore.dev> <400063.patch.b3c14f245671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400063#discussion_r2051741884
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opencamlib/default.nix b/pkgs/development/python-modules/opencamlib/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    tag = version;
> +    hash = "sha256-pUj71PdWo902dqF9O6SLnpvFooFU2OfLBv8hAVsH/iA=";
> +  };
> +
> +  build-system = [
> +    scikit-build-core
> +    cmake
> +    ninja

`cmake` and `ninja` should be in `nativeBuildInputs`.
