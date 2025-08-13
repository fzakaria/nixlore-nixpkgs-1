From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsviewer-next: init at 1.2.5
Date: Wed, 13 Aug 2025 22:00:03 +0000
Message-ID: <405918.rc2274741371@nixpkgs.nixlore.dev>
In-Reply-To: <405918.rc2271579353@nixpkgs.nixlore.dev>
References: <405918@nixpkgs.nixlore.dev> <405918.rc2271579353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405918#discussion_r2274741371
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legendsviewer-next/package.nix b/pkgs/by-name/le/legendsviewer-next/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    curl
> +  ];
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    timeout 10 $out/bin/LegendsViewer &
> +    sleep 5

I will use a log file and grep it until the server is ready then
