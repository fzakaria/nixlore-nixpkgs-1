From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Fri, 16 Aug 2024 00:02:04 +0000
Message-ID: <334274.rc1719134020@nixpkgs.nixlore.dev>
In-Reply-To: <334274.rc1719127129@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev> <334274.rc1719127129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1719134020
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -0,0 +1,104 @@
> +# Derived from https://github.com/colemickens/nixpkgs-kubernetes
> +{
> +  lib,

This came from `nixfmt`.
