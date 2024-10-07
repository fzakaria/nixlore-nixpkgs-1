From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli-extensions.azure-iot: init at 0.25.0
Date: Mon, 07 Oct 2024 10:43:16 +0000
Message-ID: <346752.rc1789974840@nixpkgs.nixlore.dev>
In-Reply-To: <346752.patch.a4fbdf4c4d03@nixpkgs.nixlore.dev>
References: <346752@nixpkgs.nixlore.dev> <346752.patch.a4fbdf4c4d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346752#discussion_r1789974840
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-iot-device/default.nix b/pkgs/development/python-modules/azure-iot-device/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    requests
> +    requests-unixsocket2
> +    janus
> +    pysocks
> +    typing-extensions
> +  ];
> +
> +  doCheck = false;

Please leave a comment why we cannot run checks.
