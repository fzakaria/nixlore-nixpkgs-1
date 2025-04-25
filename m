From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Fri, 25 Apr 2025 21:58:08 +0000
Message-ID: <401584.rc2060942998@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2060940670@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2060940670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2060942998
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    hash = "sha256-sGbjFPidPncCu9LqaeClrXoKQUzhbR1XbX8RoLuz+N8=";
> +  };
> +
> +  buildInputs = [
> +    cmake
> +  ];
> +
> +  nativeBuildInputs = [

I'd actually need to check it out, I think when I was going through it at first the build was failing but I probably had those all mixed up, I'm gonna check it out thanks :)
