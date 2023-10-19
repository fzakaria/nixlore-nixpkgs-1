From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Rainbowcrack: init at 1.8
Date: Thu, 19 Oct 2023 20:38:51 +0000
Message-ID: <261760.rc1366086330@nixpkgs.nixlore.dev>
In-Reply-To: <261760.r1688607399@nixpkgs.nixlore.dev>
References: <261760@nixpkgs.nixlore.dev> <261760.r1688607399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261760#discussion_r1366086330
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rainbowcrack/default.nix b/pkgs/tools/security/rainbowcrack/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "rainbowcrack";
> +    rev = "kali/${version}";
> +    hash = "sha256-y6jdFVQSO80YLLOitPAY8TVMUsi58B6+3bFoncwr+Qo=";
> +  };
> +
> +  passthru = {
> +      NIXPKGS_ALLOW_UNFREE = "1";
> +  };

I'm not entirely sure what was the original purpose of this, but I'm pretty sure this is strictly illegal in nixpkgs.
