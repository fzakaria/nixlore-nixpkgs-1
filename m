From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] local-content-share: init at 31
Date: Tue, 01 Jul 2025 00:48:03 +0000
Message-ID: <421331.rc2176193594@nixpkgs.nixlore.dev>
In-Reply-To: <421331.patch.9ffc4b48305c@nixpkgs.nixlore.dev>
References: <421331@nixpkgs.nixlore.dev> <421331.patch.9ffc4b48305c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421331#discussion_r2176193594
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-content-share/package.nix b/pkgs/by-name/lo/local-content-share/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = finalAttrs.pname;
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-BVO804Ndjbg4uEE1bufZcGZxEVdraV29LJ6yBWXTakA=";
> +  };
> +
> +  vendorHash = null;
> +
> +  doCheck = false;

also a bit of a nit: It might be worth including as a comment a reason for disabling the tests. E.g. if they require network access or something
