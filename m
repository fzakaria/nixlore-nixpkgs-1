From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] credo: init at 1.7.4
Date: Sun, 28 Apr 2024 21:11:39 +0000
Message-ID: <290445.rc1582393994@nixpkgs.nixlore.dev>
In-Reply-To: <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev> <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445#discussion_r1582393994
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/credo/default.nix b/pkgs/development/beam-modules/credo/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    inherit src version;
> +    sha256 = "sha256-nhTmH5FkZDVbjIVtYSfbQJ44fu/LRLLbGwEE3EriSTs=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mix escript.build

should this go in `postBuild` ?
