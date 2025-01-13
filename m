From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec2bin: init at 1.51
Date: Mon, 13 Jan 2025 18:25:32 +0000
Message-ID: <370834.rc1913633105@nixpkgs.nixlore.dev>
In-Reply-To: <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
References: <370834@nixpkgs.nixlore.dev> <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370834#discussion_r1913633105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srec2bin/package.nix b/pkgs/by-name/sr/srec2bin/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "srec2bin";
> +    repo = "srec";
> +    tag = "V${finalAttrs.version}";
> +    hash = "sha256-akExYUp59Y0XA/MWif+/agz7DcsY/8Y6UI7jt/qMdwk=";
> +  };
> +
> +  patches = [ ./package.patch ];

Would be great to upstream this and have a comment why we need this patch
