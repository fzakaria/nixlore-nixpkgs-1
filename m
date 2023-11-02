From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Thu, 02 Nov 2023 10:22:49 +0000
Message-ID: <264331.rc1379889267@nixpkgs.nixlore.dev>
In-Reply-To: <264331.rc1379598873@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.rc1379598873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1379889267
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,394 @@
> [...]
> +      extraArgs = mkOption {
> +        type = with types; listOf str;
> +        default = [ ];
> +        description = ''
> +          List of arguments to be passed to {command}`guix gc`.
> +
> +          When given no option, it will try to collect all garbage which is
> +          often inconvenient so it is recommended to set some options.

Yes. It could be made clearer by linking it to [the manual page](https://guix.gnu.org/en/manual/en/html_node/Invoking-guix-gc.html).

```suggestion
          often inconvenient so it is recommended to set [some options](https://guix.gnu.org/en/manual/en/html_node/Invoking-guix-gc.html).
```

What do you think?
