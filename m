From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Sat, 10 Feb 2024 04:02:24 +0000
Message-ID: <286284.rc1484945522@nixpkgs.nixlore.dev>
In-Reply-To: <286284.rc1479748022@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.rc1479748022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1484945522
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +        };
> +    };
> +
> +  buildInputs = [ unzip ];
> +
> +  unpackPhase = ''
> +    unzip $src
> +  '';

Thanks for explaining the cause of failure with this approach.
I like how the original `unpackPhase ` looked and I'll use that for now.
