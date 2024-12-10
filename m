From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Tue, 10 Dec 2024 05:20:19 +0000
Message-ID: <363556.rc1877334574@nixpkgs.nixlore.dev>
In-Reply-To: <363556.rc1876880523@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.rc1876880523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1877334574
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  requiredSystemFeatures = [ "big-parallel" ]; # fat LTO requires ~3.4GB RAM
> +
> +  meta = with lib; {
> +    description = "Terminal interface for large language models (LLMs)";
> +    homepage = "https://github.com/pythops/tenere";
> +    platforms = [ "x86_64-linux" ];

x86_64 was the only system I had tested on locally.  I'll remove declaring the platform here and see if any platforms fail to build during the automated PR tests
