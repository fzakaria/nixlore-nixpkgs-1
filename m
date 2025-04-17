From: "kpcyrd" <kpcyrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sh4d0wup: init at 0.11.0
Date: Thu, 17 Apr 2025 21:34:13 +0000
Message-ID: <395433.rc2049680143@nixpkgs.nixlore.dev>
In-Reply-To: <395433.rc2049638206@nixpkgs.nixlore.dev>
References: <395433@nixpkgs.nixlore.dev> <395433.rc2049638206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395433#discussion_r2049680143
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  checkInputs = [ sequoia-sq ];
> +  preCheck = ''
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${shared-mime-info}/share
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];

Thanks, I've amended the commit.
