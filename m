From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chow-multitool: init at 1.1.0
Date: Wed, 19 Feb 2025 10:05:06 +0000
Message-ID: <383187.rc1961356948@nixpkgs.nixlore.dev>
In-Reply-To: <383187.patch.cddf315fe3ee@nixpkgs.nixlore.dev>
References: <383187@nixpkgs.nixlore.dev> <383187.patch.cddf315fe3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383187#discussion_r1961356948
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chow-multitool/package.nix b/pkgs/by-name/ch/chow-multitool/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    ]
> +  );
> +
> +  meta = {
> +    homepage = "https://github.com/Chowdhury-DSP/ChowMultiTool";
> +    description = "Multi-Tool Audio Plugin";
> +    license = with lib.licenses; [ gpl3Only ];
> +    maintainers = with lib.maintainers; [ ];

Please add yourself as a maintainer or add someone who is willing to adopt this package
