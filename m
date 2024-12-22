From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copywrite: init at 0.19.0
Date: Sun, 22 Dec 2024 08:16:33 +0000
Message-ID: <349654.rc1894836002@nixpkgs.nixlore.dev>
In-Reply-To: <349654.rc1894835847@nixpkgs.nixlore.dev>
References: <349654@nixpkgs.nixlore.dev> <349654.rc1894835847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349654#discussion_r1894836002
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/hashicorp/copywrite/cmd.version=${version}"
> +    "-X github.com/hashicorp/copywrite/cmd.commit=${shortCommitHash}"
> +  ];
> +
> +  CGO_ENABLED = 0;

Other than that the PR is ready to merge I think.
