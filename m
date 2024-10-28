From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mud: init at 1.0.1
Date: Mon, 28 Oct 2024 20:46:19 +0000
Message-ID: <350895.rc1819740151@nixpkgs.nixlore.dev>
In-Reply-To: <350895.rc1819512597@nixpkgs.nixlore.dev>
References: <350895@nixpkgs.nixlore.dev> <350895.rc1819512597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350895#discussion_r1819740151
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mudgit/package.nix b/pkgs/by-name/mu/mudgit/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hatchling
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    prettytable
> +  ];
> +
> +  meta = {

As mentioned below, pytest fails.
