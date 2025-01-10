From: "oystercafe" <oystercafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Fri, 10 Jan 2025 12:41:07 +0000
Message-ID: <368124.rc1910326117@nixpkgs.nixlore.dev>
In-Reply-To: <368124.rc1910322003@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.rc1910322003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1910326117
X-GitHub-Login: oystercafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-zKPoJFfgqi6ZIeZKJy7YeYuqHWVPH0LXvWpOYCEM7dE=";
> +  };
> +
> +  vendorHash = "sha256-76bLk4zten9SGXbt/M8VKPSylCwQqclyscSVQQaAtbA=";
> +
> +  ldflags = [
> +    "-X github.com/UpCloudLtd/upcloud-cli/v3/internal/config.Version=${version}"

This is an interesting error... seeing as there's [https://github.com/UpCloudLtd/upcloud-cli/tree/main/.ci/tools](https://github.com/UpCloudLtd/upcloud-cli/tree/main/.ci/tools)

Do you know what the actual problem might be?
