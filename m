From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vegastrike: init at 0.8.0
Date: Fri, 26 Jul 2024 13:32:07 +0000
Message-ID: <285802.rc1693068279@nixpkgs.nixlore.dev>
In-Reply-To: <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
References: <285802@nixpkgs.nixlore.dev> <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285802#discussion_r1693068279
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vegastrike/package.nix b/pkgs/by-name/ve/vegastrike/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-8NwXp7PDh8DL777LZcpyC2UmKFwzg1XKIGrL5hzKpbg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    makeWrapper
> +  ];

Do you need those two during the runtime? Otherwise I'd put them into `buildInputs`
