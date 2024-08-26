From: "textshell" <textshell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termpaint: init at 0.3.0
Date: Mon, 26 Aug 2024 18:09:34 +0000
Message-ID: <335576.rc1731620994@nixpkgs.nixlore.dev>
In-Reply-To: <335576.rc1730928575@nixpkgs.nixlore.dev>
References: <335576@nixpkgs.nixlore.dev> <335576.rc1730928575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335576#discussion_r1731620994
X-GitHub-Login: textshell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termpaint/package.nix b/pkgs/by-name/te/termpaint/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  patches = [ ./0001-meson.build-use-prefix.patch ];
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    cmake

I looks like on nix cmake is not useful while building.
So i think it can be removed.
