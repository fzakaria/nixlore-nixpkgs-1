From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: init at 0.4.2
Date: Wed, 29 May 2024 05:51:21 +0000
Message-ID: <292948.rc1618220190@nixpkgs.nixlore.dev>
In-Reply-To: <292948.rc1618093599@nixpkgs.nixlore.dev>
References: <292948@nixpkgs.nixlore.dev> <292948.rc1618093599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292948#discussion_r1618220190
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    withSvtav1
> +    withRav1e
> +    withVpx
> +    withX264
> +    withX265
> +  ])
> +  "At least one encoder is required!";
> +symlinkJoin {

thank you for clarification
