From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.credstash: refactor
Date: Wed, 10 Apr 2024 10:23:59 +0000
Message-ID: <303059.rc1559204467@nixpkgs.nixlore.dev>
In-Reply-To: <303059.rc1559180357@nixpkgs.nixlore.dev>
References: <303059@nixpkgs.nixlore.dev> <303059.rc1559180357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303059#discussion_r1559204467
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/credstash/default.nix b/pkgs/development/python-modules/credstash/default.nix
> @@ -24,17 +41,29 @@ buildPythonPackage rec {
> [...]
>  
>    meta = with lib; {
>      description = "A utility for managing secrets in the cloud using AWS KMS and DynamoDB";
> -    mainProgram = "credstash";
>      homepage = "https://github.com/LuminalOSS/credstash";
> +    changelog = "https://github.com/fugue/credstash/releases/tag/v${version}";
>      license = licenses.asl20;
> +    maintainers = with maintainers; [ oxzi ];

Sorry, my bad.
