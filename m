From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwalarmd: init at 0.1.0
Date: Thu, 30 May 2024 15:44:59 +0000
Message-ID: <315703.rc1620987868@nixpkgs.nixlore.dev>
In-Reply-To: <315703.rc1620738707@nixpkgs.nixlore.dev>
References: <315703@nixpkgs.nixlore.dev> <315703.rc1620738707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315703#discussion_r1620987868
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwalarmd/package.nix b/pkgs/by-name/pw/pwalarmd/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.1.0";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ alsa-lib ];
> +
> +  src = fetchFromGitHub {
> +    owner = "amyipdev";
> +    repo = pname;

Yeah it should be "pwalarmd"; instead of pname. See https://github.com/NixOS/nixpkgs/issues/277994
