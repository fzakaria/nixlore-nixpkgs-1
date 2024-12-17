From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-over-https: init at 2.3.7
Date: Tue, 17 Dec 2024 13:40:46 +0000
Message-ID: <365313.rc1888539106@nixpkgs.nixlore.dev>
In-Reply-To: <365313.rc1887637639@nixpkgs.nixlore.dev>
References: <365313@nixpkgs.nixlore.dev> <365313.rc1887637639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365313#discussion_r1888539106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dns-over-https/package.nix b/pkgs/by-name/dn/dns-over-https/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  subPackages = [
> +    "doh-client"
> +    "doh-server"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

It contains two programs. I don't know how to set it.
