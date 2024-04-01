From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flye: init at 2.9.3
Date: Mon, 01 Apr 2024 07:53:38 +0000
Message-ID: <299431.rc1546066589@nixpkgs.nixlore.dev>
In-Reply-To: <299431.rc1544867944@nixpkgs.nixlore.dev>
References: <299431@nixpkgs.nixlore.dev> <299431.rc1544867944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299431#discussion_r1546066589
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  buildInputs = [
> +    zlib
> +    curl
> +    libdeflate
> +  ];
> +
> +  patches = [ ./aarch64-fix.patch ];

no worries

my original comment had "no need to change", that was my intention from beginning
