From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Sun, 25 Aug 2024 09:56:28 +0000
Message-ID: <337212.rc1730298524@nixpkgs.nixlore.dev>
In-Reply-To: <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1730298524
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

I probably won't be a reliable maintainer, so leaving out a maintainers list for now.

Given that this is very similar to amazon-ssm-agent (both in build system and deployment scenario), would any of that package's maintainers be interested in being maintainers for this package? (cc: @copumpkin @manveru @anthonyroussel @arianvp)
