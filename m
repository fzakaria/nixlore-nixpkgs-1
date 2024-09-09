From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termpaint: init at 0.3.0
Date: Mon, 09 Sep 2024 02:47:44 +0000
Message-ID: <335576.rc1749487566@nixpkgs.nixlore.dev>
In-Reply-To: <335576.rc1730927346@nixpkgs.nixlore.dev>
References: <335576@nixpkgs.nixlore.dev> <335576.rc1730927346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335576#discussion_r1749487566
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termpaint/package.nix b/pkgs/by-name/te/termpaint/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "-Dttyrescue-path=libexec/"
> +    "-Dttyrescue-install=true"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "low level terminal interface library";

This is not resolved
