From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liblsl and python3.pkgs.pylsl: init at 1.16.2
Date: Tue, 22 Oct 2024 12:50:21 +0000
Message-ID: <350286.rc1810665629@nixpkgs.nixlore.dev>
In-Reply-To: <350286.patch.cc61a44bf9aa@nixpkgs.nixlore.dev>
References: <350286@nixpkgs.nixlore.dev> <350286.patch.cc61a44bf9aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350286#discussion_r1810665629
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylsl/default.nix b/pkgs/development/python-modules/pylsl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  pythonImportsCheck = [ "pylsl" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings (pylsl) for liblsl";
> +    homepage = "https://github.com/labstreaminglayer/pylsl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

You need to add yourself as a maintainer
