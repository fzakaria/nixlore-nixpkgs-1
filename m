From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnote: init at 0.15.1
Date: Sun, 29 Dec 2024 12:34:53 +0000
Message-ID: <366799.rc1899122910@nixpkgs.nixlore.dev>
In-Reply-To: <366799.rc1899122760@nixpkgs.nixlore.dev>
References: <366799@nixpkgs.nixlore.dev> <366799.rc1899122760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366799#discussion_r1899122910
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  '';
> +
> +  checkFlags = [
> +    "-p 1"
> +  ];
> +
> +  vendorHash = "sha256-4mP5z3ZVlHYhItRjkbXvcOxVm6PuZ6viL2GHqzCH9tA=";
> +

__darwinAllowLocalNetworking is under ldflags.
