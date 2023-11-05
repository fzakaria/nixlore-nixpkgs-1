From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto{11,17,19}: init at 11.0.20.9.1/17.0.8.8.1/19.0.2.7.1
Date: Sun, 05 Nov 2023 06:59:02 +0000
Message-ID: <263736.rc1382518264@nixpkgs.nixlore.dev>
In-Reply-To: <263736.patch.3cd0e6f2d380@nixpkgs.nixlore.dev>
References: <263736@nixpkgs.nixlore.dev> <263736.patch.3cd0e6f2d380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263736#discussion_r1382518264
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -0,0 +1,127 @@
> +{ jdk
> +, correttoVersion

Maybe simply use `version`?
