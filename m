From: "JetpackJackson" <JetpackJackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.dbglib: init at 0.3.0
Date: Fri, 22 Mar 2024 13:11:02 +0000
Message-ID: <297892.rc1535550119@nixpkgs.nixlore.dev>
In-Reply-To: <297892.rc1534934276@nixpkgs.nixlore.dev>
References: <297892@nixpkgs.nixlore.dev> <297892.rc1534934276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297892#discussion_r1535550119
X-GitHub-Login: JetpackJackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbglib/default.nix b/pkgs/development/python-modules/dbglib/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [
> +    poetry-core
> +  ];
> +  pythonImportsCheck = [
> +    "dbglib"
> +  ];
> +  meta = with lib; {
> +    mainProgram = "dbglib";

Ah ok, I didn't know that. Yes, it's just a library so I'll make that change.
