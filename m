From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-terminal-exec: init module
Date: Thu, 11 Apr 2024 16:08:12 +0000
Message-ID: <303225.rc1561278755@nixpkgs.nixlore.dev>
In-Reply-To: <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
References: <303225@nixpkgs.nixlore.dev> <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303225#discussion_r1561278755
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/terminal-exec.nix b/nixos/modules/config/xdg/terminal-exec.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +      config = mkOption {
> +        type = with types; attrsOf (listOf str);
> +        default = { };
> +        description = ''
> +          Configuration options for XDG terminal execution utility.
> +
> +          The keys are the desktop environments, and the values are the list of teminals' [desktop file ID](https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s02.html#desktop-file-id) to try.

```suggestion
          The keys are the desktop environments, and the values are a list of terminals' [desktop file IDs](https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s02.html#desktop-file-id) to try.
```
