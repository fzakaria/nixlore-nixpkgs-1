From: "WoutSwinkels" <WoutSwinkels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpi: init at 1.0.6
Date: Thu, 24 Oct 2024 09:34:36 +0000
Message-ID: <349522.rc1814637187@nixpkgs.nixlore.dev>
In-Reply-To: <349522.rc1812274932@nixpkgs.nixlore.dev>
References: <349522@nixpkgs.nixlore.dev> <349522.rc1812274932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349522#discussion_r1814637187
X-GitHub-Login: WoutSwinkels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpi/package.nix b/pkgs/by-name/tp/tpi/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "tpi";
> +  version = "1.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "turing-machines";
> +    repo = "tpi";
> +    rev = "v1.0.6";
> +    sha256 = "1ax43dbyy41awf7s5x6kcx96dwjl3d2iir1l3qdqlbw9g1ps8jmf";

Thank you for clarifying. I will update it
