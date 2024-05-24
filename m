From: "estka" <estka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-squid-exporter: init at 1.11.0
Date: Fri, 24 May 2024 11:56:52 +0000
Message-ID: <311903.rc1613364701@nixpkgs.nixlore.dev>
In-Reply-To: <311903.patch.4e39b22db313@nixpkgs.nixlore.dev>
References: <311903@nixpkgs.nixlore.dev> <311903.patch.4e39b22db313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311903#discussion_r1613364701
X-GitHub-Login: estka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-squid-exporter/package.nix b/pkgs/by-name/pr/prometheus-squid-exporter/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = "squid-exporter";
> +    rev = "v${version}";
> +    sha256 = "sha256-43f6952IqUHoB5CN0p5R5J/sMKbTe2msF9FGqykwMBo=";
> +  };
> +
> +  vendorHash = null;
> +
> +  meta = with lib; {

please reduce [`with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
