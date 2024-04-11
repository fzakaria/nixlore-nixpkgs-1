From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc1541: init at 4.1
Date: Thu, 11 Apr 2024 12:57:56 +0000
Message-ID: <291473.rc1560983723@nixpkgs.nixlore.dev>
In-Reply-To: <291473.rc1560466063@nixpkgs.nixlore.dev>
References: <291473@nixpkgs.nixlore.dev> <291473.rc1560466063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291473#discussion_r1560983723
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromBitbucket {
> +    owner = "ptv_claus";
> +    repo = "cc1541";
> +    rev = version;
> +    hash = "sha256-b8cEGC3WxrjebQjed/VD9SIWkiQpNaE2yW+bQRCtmSs=";
> +  };
> +
> +  ENABLE_MAN = 1;

@OPNA2608  Why bother? Is this not just an aesthetic thing? Does it have any tangible impact?
