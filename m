From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scenedetect: init at 0.6.6
Date: Fri, 25 Apr 2025 08:23:54 +0000
Message-ID: <401450.rc2059791320@nixpkgs.nixlore.dev>
In-Reply-To: <401450.rc2059362398@nixpkgs.nixlore.dev>
References: <401450@nixpkgs.nixlore.dev> <401450.rc2059362398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401450#discussion_r2059791320
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  preCheck = ''
> +    ln -s ${testsResources}/tests/resources tests/
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

Good to know! I've never knew this existed. Found it deep in the nixpkgs manual.
