From: "jaki161" <jaki161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious-router: init at 1.1
Date: Tue, 05 Mar 2024 21:49:15 +0000
Message-ID: <291384.rc1513541228@nixpkgs.nixlore.dev>
In-Reply-To: <291384.rc1513193017@nixpkgs.nixlore.dev>
References: <291384@nixpkgs.nixlore.dev> <291384.rc1513193017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291384#discussion_r1513541228
X-GitHub-Login: jaki161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious-router/package.nix b/pkgs/by-name/in/invidious-router/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-c03vYidm8SkoesRVQZdg/bCp9LIpdTmpXdfwInlHBKk=";
> +
> +  doCheck = true;
> +
> +  meta = {
> +    homepage = "https://gitlab.com/gaincoder/invidious-router/";
> +    description = "A Go application that routes requests to different Invidious instances based on their health status and (optional) response time";
> +    license = with lib.licenses; [ mit ];

@AndersonTorres told me to do so, I initally had this specified like you propose. I don't want to change this as it is already approved.
