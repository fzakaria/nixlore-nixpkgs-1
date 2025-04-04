From: "Arbel-arad" <Arbel-arad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptographic-id-rs: init at 0.4.1
Date: Fri, 04 Apr 2025 21:13:26 +0000
Message-ID: <394849.rc2029440515@nixpkgs.nixlore.dev>
In-Reply-To: <394849.rc2029434766@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev> <394849.rc2029434766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849#discussion_r2029440515
X-GitHub-Login: Arbel-arad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptographic-id-rs/package.nix b/pkgs/by-name/cr/cryptographic-id-rs/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  # tests are broken without access to TPM / swTPM
> +  doCheck = false;
> +
> +  env = {
> +    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
> +  };
> +

done, thanks
