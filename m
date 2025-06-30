From: "Redlonghead" <Redlonghead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pakku: init at 1.2.1
Date: Mon, 30 Jun 2025 15:37:41 +0000
Message-ID: <421153.rc2175376858@nixpkgs.nixlore.dev>
In-Reply-To: <421153.rc2174169123@nixpkgs.nixlore.dev>
References: <421153@nixpkgs.nixlore.dev> <421153.rc2174169123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421153#discussion_r2175376858
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  gradleBuildTask = "jvmJar";
> +
> +  nativeBuildInputs = [
> +    gradle
> +    makeWrapper
> +    installShellFiles
> +  ];

When I add that the build starts to not work ;/

I'm assuming its from how gradle is building it as the framework for [gradle](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gradle.section.md) doesn't add it in as well
