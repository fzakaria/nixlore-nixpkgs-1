From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Wed, 12 Aug 2026 07:47:47 +0000
Message-ID: <417565.rc3764525650@nixpkgs.nixlore.dev>
In-Reply-To: <417565.rc3753702040@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev> <417565.rc3753702040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#discussion_r3764525650
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-toolbox/package.nix b/pkgs/by-name/mc/mcp-toolbox/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "googleapis";
> +    repo = "mcp-toolbox";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-UlvclBwUM6jsF7z43381gsxW/SLNNwRCS6Ix9pB/05U=";
> +    fetchSubmodules = true;
> +  };
> +
> +  postPatch = "rm -rf docs";

fixed in [8a511de](https://github.com/NixOS/nixpkgs/pull/417565/commits/8a511dea9b9c56057cb4f25723697da9bec05962)
