From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Tue, 21 Jan 2025 00:22:53 +0000
Message-ID: <370942.rc1922928666@nixpkgs.nixlore.dev>
In-Reply-To: <370942.rc1922928415@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev> <370942.rc1922928415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#discussion_r1922928666
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-thumb/package.nix b/pkgs/by-name/st/stl-thumb/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "unlimitedbacon";
> +    repo = "stl-thumb";
> +    rev = "v${version}";
> +    sha256 = "sha256-sMgYrVQAtyVTfQyuTb/8OtRuDpagNQpt5YoF9lGIMHg=";
> +  };
> +
> +  cargoLock = {

Oops, you added already so this part can be removed then
