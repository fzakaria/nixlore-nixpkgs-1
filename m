From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Mon, 26 Aug 2024 08:02:35 +0000
Message-ID: <337212.rc1730855834@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1730298524@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1730298524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1730855834
X-GitHub-Login: arianvp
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

It's a custom module. I should open a PR for it  perhaps.  I have a similar one in my homelab:

* https://github.com/arianvp/nixos-village/blob/main/nix/mixins/aws.nix
* https://github.com/arianvp/nixos-village/blob/main/nix/modules/fluent-bit.nix
