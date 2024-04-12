From: "SebastianWendel" <SebastianWendel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-dnssec-exporter: init
Date: Fri, 12 Apr 2024 09:17:37 +0000
Message-ID: <302375.rc1562285027@nixpkgs.nixlore.dev>
In-Reply-To: <302375.rc1562278523@nixpkgs.nixlore.dev>
References: <302375@nixpkgs.nixlore.dev> <302375.rc1562278523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302375#discussion_r1562285027
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "prometheus-dnssec-exporter";
> +    rev = "b638685ed8d5919a88b45e85b3aec702f0fcc393";
> +    hash = "sha256-SGoQKSgTRfSyA65xEZ9P7Z956sLMhB88h3HaXmFywiQ=";
> +  };
> +
> +  vendorHash = "sha256-u7X8v7h1aL8B1el4jFzGRKHvnaK+Rz0OCitaC6xgyjw=";
> +
> +  doCheck = false;

Good point. I must confess that I had probably mistakenly taken that from another package. I'll check it out.
