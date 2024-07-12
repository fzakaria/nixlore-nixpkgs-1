From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.46.6
Date: Fri, 12 Jul 2024 10:44:47 +0000
Message-ID: <323429.rc1675670779@nixpkgs.nixlore.dev>
In-Reply-To: <323429.patch.ba660589411f@nixpkgs.nixlore.dev>
References: <323429@nixpkgs.nixlore.dev> <323429.patch.ba660589411f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323429#discussion_r1675670779
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc

Do you mean `stdenv.cc.cc.lib`?
