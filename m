From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Thu, 03 Oct 2024 08:58:41 +0000
Message-ID: <345996.rc1785875992@nixpkgs.nixlore.dev>
In-Reply-To: <345996.rc1785244484@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.rc1785244484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1785875992
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.3.1";
> +  meta = {
> +    maintainers = [ "ForgottenBeast" ];
> +    mainProgram = "vanguards";
> +    license = "MIT";
> +    description = ''
> +      Runs alongside tor and interacts with its control port
> +      in order to protect and alert against guard node attacks on hidden services'';

Fixed
