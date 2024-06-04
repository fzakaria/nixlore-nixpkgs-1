From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Tue, 04 Jun 2024 03:24:08 +0000
Message-ID: <316248.rc1625284254@nixpkgs.nixlore.dev>
In-Reply-To: <316248.rc1623380013@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.rc1623380013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1625284254
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      black
> +      # langfuse
> +      youtube-transcript-api
> +      pytube
> +    ]
> +  );
> +in
> +writeShellApplication {

Done here: https://github.com/NixOS/nixpkgs/pull/316248/commits/76f247f67525dc076fe409b6d31364c640d5f127
