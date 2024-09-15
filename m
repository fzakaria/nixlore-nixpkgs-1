From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: update `Installing` section
Date: Sun, 15 Sep 2024 18:44:06 +0000
Message-ID: <341995.rc1760263167@nixpkgs.nixlore.dev>
In-Reply-To: <341995.patch.3e4a99091d0a@nixpkgs.nixlore.dev>
References: <341995@nixpkgs.nixlore.dev> <341995.patch.3e4a99091d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341995#discussion_r1760263167
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -496,6 +496,14 @@ Use the following commands:
> [...]
>  
> +    If you have a user account declared in your `configuration.nix`
> +    and plan to log in using this user, you should set a password
> +    before rebooting, e.g. for the `alice` user:
> +
> +    ```ShellSession
> +    # nixos-enter --root /mnt -c 'passwd alice'
> +    ```

The instruction is already conditional, so I don't think it's "should" but "must", at which point we can use imperative.

````suggestion
    If you have a user account declared in your `configuration.nix` and plan to log in using this user, set a password before rebooting, e.g. for the `alice` user:

    ```ShellSession
    # nixos-enter --root /mnt -c 'passwd alice'
    ```
````
