From: "oystercafe" <oystercafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Wed, 25 Dec 2024 21:13:24 +0000
Message-ID: <368124.rc1897478146@nixpkgs.nixlore.dev>
In-Reply-To: <368124.rc1897446096@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.rc1897446096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1897478146
X-GitHub-Login: oystercafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/upcloud-cli/default.nix b/pkgs/tools/admin/upcloud-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "upcloud-cli";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-0hXqqLqZLX9zkRk6/sOh3/w+v5piuAV1277Nk6w1i6s=";
> +  };
> +
> +  vendorHash = "sha256-Sl9D8PyqWfTBrPsVxJtLmU3Qxe5f3kpwd5Oi+5YZ4oo=";
> +
> +  doCheck = false;

okie dokie, well none fail ^_^

https://github.com/user-attachments/assets/2615bb6c-c6a0-449b-9059-2b96708e2db6
