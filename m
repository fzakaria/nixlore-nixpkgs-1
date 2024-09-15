From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Sun, 15 Sep 2024 03:58:42 +0000
Message-ID: <337212.rc1759959037@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1730298524@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1730298524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1759959037
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    description = "CloudWatch Agent enables you to collect and export host-level metrics and logs on instances running Linux or Windows server.";
> +    homepage = "https://github.com/aws/amazon-cloudwatch-agent";
> +    license = lib.licenses.mit;
> +    mainProgram = "amazon-cloudwatch-agent";
> +    platforms = lib.platforms.unix;
> +  };

Just getting a maintainer since I probably won't be a reliable one. I can add you as maintainer then rebase to fix the release docs merge conflict.
