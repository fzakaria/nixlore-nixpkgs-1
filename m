From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Wed, 02 Oct 2024 21:00:03 +0000
Message-ID: <345996.rc1785244742@nixpkgs.nixlore.dev>
In-Reply-To: <345996.r2344095257@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.r2344095257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1785244742
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    maintainers = [ "ForgottenBeast" ];
> +    mainProgram = "vanguards";
> +    license = "MIT";
> +    description = ''
> +      Runs alongside tor and interacts with its control port
> +      in order to protect and alert against guard node attacks on hidden services'';
> +  };
> +  doCheck = false;

Can you explain why this is here?
