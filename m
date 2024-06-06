From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Thu, 06 Jun 2024 13:52:35 +0000
Message-ID: <315409.rc1629600064@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1629600064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ossia-score/default.nix b/pkgs/applications/audio/ossia-score/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    "-llilv-0"
> +    "-lsuil-0"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cmake -DCMAKE_INSTALL_DO_STRIP=1 -DCOMPONENT=OssiaScore -P cmake_install.cmake

We cannot use cmakeFlags here?
