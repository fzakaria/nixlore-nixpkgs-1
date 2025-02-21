From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netron: init at 8.1.8
Date: Fri, 21 Feb 2025 07:19:30 +0000
Message-ID: <383847.rc1964991466@nixpkgs.nixlore.dev>
In-Reply-To: <383847.rc1964955917@nixpkgs.nixlore.dev>
References: <383847@nixpkgs.nixlore.dev> <383847.rc1964955917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383847#discussion_r1964991466
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netron/package.nix b/pkgs/by-name/ne/netron/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/lutzroeder/netron/releases/tag/v${version}";
> +    inherit description;
> +    homepage = "https://netron.app";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ flokli ];
> +    mainProgram = "netron";
> +    platforms = electron.meta.platforms;

Done
