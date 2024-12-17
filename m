From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1
Date: Tue, 17 Dec 2024 20:09:56 +0000
Message-ID: <365723.rc1889151594@nixpkgs.nixlore.dev>
In-Reply-To: <365723.rc1888735607@nixpkgs.nixlore.dev>
References: <365723@nixpkgs.nixlore.dev> <365723.rc1888735607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365723#discussion_r1889151594
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  python = python3.withPackages (
> +    ps: with ps; [
> +      capstone
> +      colorama
> +      flake8
> +      fusepy
> +      pkgs.keystone

Yes, you are 100% right. I accidentally left it in there. It was meant to only include `keystone-engine`.
