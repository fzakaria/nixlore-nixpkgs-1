From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] aws-signing-helper: init at 1.3.0
Date: Wed, 04 Dec 2024 22:28:57 +0000
Message-ID: <361853.rc1870365567@nixpkgs.nixlore.dev>
In-Reply-To: <361853.r2480043404@nixpkgs.nixlore.dev>
References: <361853@nixpkgs.nixlore.dev> <361853.r2480043404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361853#discussion_r1870365567
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-signing-helper/package.nix b/pkgs/by-name/aw/aws-signing-helper/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "AWS Signing Helper for IAM Roles Anywhere";
> +    homepage = "https://github.com/aws/rolesanywhere-credential-helper";
> +    changelog = "https://github.com/aws/rolesanywhere-credential-helper/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    mainProgram = "aws-signing-helper";
> +    maintainers = with maintainers; [ pandanz ];

You need to add `pandanz` to the maintainers list
