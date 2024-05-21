From: "jonochang" <jonochang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Tue, 21 May 2024 11:34:17 +0000
Message-ID: <312426.rc1608166915@nixpkgs.nixlore.dev>
In-Reply-To: <312426.rc1607231474@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.rc1607231474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1608166915
X-GitHub-Login: jonochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  stackql,
> +}:
> +
> +buildGoModule rec {
> +  pname = "stackql";
> +  version = "0.5.643";
> +
> +  versionComponents = lib.splitVersion version;

removed
