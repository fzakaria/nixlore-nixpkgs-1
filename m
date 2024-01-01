From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 01 Jan 2024 00:18:06 +0000
Message-ID: <264087.rc1438942647@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1438938908@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1438938908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1438942647
X-GitHub-Login: dotlambda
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

And I think
```suggestion
  leonm1 = {
    github = "leonm1";
    githubId = 32306579;
    keys = [{
      fingerprint = "C12D F14B DC9D 64E1 44C3  4D8A 755C DA4E 5923 416A";
    }];
    matrix = "@mattleon:matrix.org";
    name = "Matt Leon";
  };
```
is preferred.
