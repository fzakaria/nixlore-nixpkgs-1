From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Mon, 02 Jun 2025 21:39:35 +0000
Message-ID: <413357.rc2122207845@nixpkgs.nixlore.dev>
In-Reply-To: <413357.rc2122197831@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.rc2122197831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2122207845
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${finalAttrs.src}/Cargo.lock";
> +    outputHashes = {
> +      "mdns-sd-0.10.4" = "sha256-y8pHtG7JCJvmWCDlWuJWJDbCGOheD4PN+WmOxnakbE4=";
> +      "rqs_lib-0.11.5" = "sha256-wD7ZQ5OvIrjNHy3f3ss3bgNJn3l+7cUJjokonCLGE9w=";
> +      "sys_metrics-0.2.7" = "sha256-hCialGTBTA7QdiqlTV6sBdiXpgDEB+96IWLFV2M+36o=";
> +    };
> +  };

Sorry, the IFD is a result from my suggestion. As your suggestion resolves this, I will note that and try to improve my reviews based on it.
