From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Mon, 23 Jun 2025 12:14:33 +0000
Message-ID: <419116.rc2161479205@nixpkgs.nixlore.dev>
In-Reply-To: <419116.patch.0421dbf59479@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.patch.0421dbf59479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2161479205
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
> @@ -1,38 +1,136 @@
> [...]
> +  dotnetFlags = [ "-p:TargetFrameworks=net8.0" ];
> +
> +  enableParallelBuilding = false;
> +
> +  nativeBuildInputs = [
> +    git
> +    cmake
> +    gcc

should `gcc` be in `buildInputs`?
