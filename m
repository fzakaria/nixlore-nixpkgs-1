From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smpmgr: init at 0.11.0, python312Packages.smpclient: init at 4.4.2, python312Packages.smp: init at 3.3.1
Date: Thu, 10 Apr 2025 22:50:13 +0000
Message-ID: <389115.rc2038480851@nixpkgs.nixlore.dev>
In-Reply-To: <389115.rc2038450543@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev> <389115.rc2038450543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115#discussion_r2038480851
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-HNL9e3D/uZwJI0d4escbhe51zKH7hBFAnCGZZuZdla4=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    poetry-core
> +    poetry-dynamic-versioning
> +    setuptools
> +    wheel

I made the change. Please review it again when you have time.
