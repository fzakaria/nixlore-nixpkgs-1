From: "jcmuller" <jcmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pa-notify: init at 1.5.0
Date: Fri, 16 Feb 2024 15:25:10 +0000
Message-ID: <284867.rc1492636039@nixpkgs.nixlore.dev>
In-Reply-To: <284867.rc1492622360@nixpkgs.nixlore.dev>
References: <284867@nixpkgs.nixlore.dev> <284867.rc1492622360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284867#discussion_r1492636039
X-GitHub-Login: jcmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    cmake

Oh, I misunderstood the reach of the previous comment. It makes total sense. Thanks for flagging. Fixed.
