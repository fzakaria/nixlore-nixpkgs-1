From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tianshou: init at 1.1.0; sensai-utils: init at 1.4.0; rlcard: patch distutils; pettingzoo: fix dependencies
Date: Sun, 23 Feb 2025 14:59:41 +0000
Message-ID: <384526.rc1966805746@nixpkgs.nixlore.dev>
In-Reply-To: <384526.patch.80aedefba4c9@nixpkgs.nixlore.dev>
References: <384526@nixpkgs.nixlore.dev> <384526.patch.80aedefba4c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384526#discussion_r1966805746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tianshou/default.nix b/pkgs/development/python-modules/tianshou/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +
> +    # robotics = [
> +    #   gymnasium-robotics
> +    # ];
> +
> +    # vizdoom = [
> +    #   vizdoom
> +    # ];

```suggestion
    # not packaged yet
    # envpool = [
    #   envpool
    # ];
    # robotics = [
    #   gymnasium-robotics
    # ];
    # vizdoom = [
    #   vizdoom
    # ];
```
