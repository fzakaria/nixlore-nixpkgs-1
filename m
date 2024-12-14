From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sat, 14 Dec 2024 09:50:29 +0000
Message-ID: <365142.rc1885002247@nixpkgs.nixlore.dev>
In-Reply-To: <365142@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885002247
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-client/nlohmann_json_373_dep.nix b/pkgs/by-name/mc/mcpelauncher-client/nlohmann_json_373_dep.nix
> @@ -0,0 +1,28 @@
> +{

Can't we just override nlohmann_json?
