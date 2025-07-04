From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Fri, 04 Jul 2025 14:52:18 +0000
Message-ID: <419116.rc2185568649@nixpkgs.nixlore.dev>
In-Reply-To: <419116.patch.66e4f8beb10b@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.patch.66e4f8beb10b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2185568649
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
> @@ -0,0 +1,108 @@
> +{

I believe renaming the recipe should be the first commit to minimize changes. Also, please include the unstable binary recipe so we keep both.
