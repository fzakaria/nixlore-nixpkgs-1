From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312package.metaflow: init at 2.13.9
Date: Mon, 10 Feb 2025 17:17:26 +0000
Message-ID: <380873.rc1949563590@nixpkgs.nixlore.dev>
In-Reply-To: <380873.patch.cab22b674f9b@nixpkgs.nixlore.dev>
References: <380873@nixpkgs.nixlore.dev> <380873.patch.cab22b674f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873#discussion_r1949563590
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "metaflow" ];
> +
> +  meta = with lib; {
> +    description = "Metaflow: More Data Science, Less Engineering";

Can you remove the `Metaflow: ` prefix or even use the description at https://github.com/netflix/metaflow which is `Open Source AI/ML Platform`?
