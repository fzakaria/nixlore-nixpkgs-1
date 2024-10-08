From: "m1dugh" <m1dugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-licence-detector: init at 0.7.0
Date: Tue, 08 Oct 2024 16:19:39 +0000
Message-ID: <347304.rc1792171643@nixpkgs.nixlore.dev>
In-Reply-To: <347304.patch.88e28310f43e@nixpkgs.nixlore.dev>
References: <347304@nixpkgs.nixlore.dev> <347304.patch.88e28310f43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347304#discussion_r1792171643
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-licence-detector/package.nix b/pkgs/by-name/go/go-licence-detector/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorHash = "sha256-7vIP5pGFH6CbW/cJp+DiRg2jFcLFEBl8dQzUw1ogTTA=";
> +
> +  meta = with lib; {
> +    description = "Detect licences in Go projects and generate documentation";
> +    homepage = "https://github.com/elastic/go-licence-detector";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ SuperSandro2000 ];
> +  };

Hello,
usage of nested `with lib;` is discouraged.
