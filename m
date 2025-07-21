From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Mon, 21 Jul 2025 11:37:19 +0000
Message-ID: <419116.rc2218932953@nixpkgs.nixlore.dev>
In-Reply-To: <419116.r3037679159@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.r3037679159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2218932953
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/common.nix b/pkgs/by-name/re/renode/common.nix
> @@ -0,0 +1,118 @@
> +{

Is it better to include that as a function in the original recipe and pass it through externally, so the other recipes can use it instead of adding it directly as a file?
