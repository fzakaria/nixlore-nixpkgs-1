From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxcontrib-moderncmakedomain init at 3.29.0
Date: Thu, 15 Aug 2024 05:50:08 +0000
Message-ID: <305426.rc1717986979@nixpkgs.nixlore.dev>
In-Reply-To: <305426.rc1712409057@nixpkgs.nixlore.dev>
References: <305426@nixpkgs.nixlore.dev> <305426.rc1712409057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305426#discussion_r1717986979
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeCheckInputs = [
> +    defusedxml
> +    pytestCheckHook
> +    sphinx
> +  ];
> +
> +  pythonNamespaces = [ "sphinxcontrib" ];
> +

Sounds good. Thanks for the feedback
