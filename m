From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:44:45 +0000
Message-ID: <264087.rc1452760386@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1438938908@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1438938908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452760386
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11521,6 +11521,15 @@
> [...]
> +    github = "leonm1";
> +    githubId = 32306579;
> +    keys = [{
> +      fingerprint = "C12D F14B DC9D 64E1 44C3  4D8A 755C DA4E 5923 416A";
> +    }];
> +    matrix = "@mattleon:matrix.org";
> +    name = "Matt Leon";
> +  };

Made a separate commit to follow [pkgs/README.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). I updated my maintainer handle to follow the recommendation, since I understand that can be confusing to some and don't want to cause confusion.
