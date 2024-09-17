From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Tue, 17 Sep 2024 17:09:56 +0000
Message-ID: <309025.rc1763599087@nixpkgs.nixlore.dev>
In-Reply-To: <309025.rc1763587966@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev> <309025.rc1763587966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#discussion_r1763599087
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -266,6 +266,9 @@
>    a static `user` and `group`. The `writablePaths` option has been removed and
>    the models directory is now always exempt from sandboxing.
>  
> +- The `sshd` module now doesn't include `%h/.ssh/authorized_keys` as `AuthorizedKeysFile` unless
> +  `services.openssh.authorizedKeysInHomedir` is set. (`false` for `stateVersion` 24.11 onwards)

Thanks a bunch.  :heart:
