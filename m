From: "fccapria" <fccapria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandbar: init at v0.1
Date: Fri, 19 Apr 2024 10:50:46 +0000
Message-ID: <304029.rc1572190486@nixpkgs.nixlore.dev>
In-Reply-To: <304029.rc1572067424@nixpkgs.nixlore.dev>
References: <304029@nixpkgs.nixlore.dev> <304029.rc1572067424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304029#discussion_r1572190486
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sandbar/package.nix b/pkgs/by-name/sa/sandbar/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kolunmi/sandbar";
> +    description = "DWM-like bar for the river wayland compositor";
> +    license = licenses.gpl3;

Thank you, just done.
