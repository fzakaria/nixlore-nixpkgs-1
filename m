From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: improve "enable" descriptions
Date: Thu, 04 Apr 2024 19:46:25 +0000
Message-ID: <301325.rc1552332585@nixpkgs.nixlore.dev>
In-Reply-To: <301325.patch.11e340d2cc24@nixpkgs.nixlore.dev>
References: <301325@nixpkgs.nixlore.dev> <301325.patch.11e340d2cc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301325#discussion_r1552332585
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/minipro.nix b/nixos/modules/programs/minipro.nix
> @@ -8,8 +8,8 @@ in
>      programs.minipro = {
>        enable = lib.mkEnableOption (lib.mdDoc "minipro") // {
>          description = lib.mdDoc ''
> -          Installs minipro and its udev rules.
> -          Users of the `plugdev` group can interact with connected MiniPRO chip programmers.
> +          minipro and its udev rules.
> +          Users of the `plugdev` group can interact with connected MiniPRO chip programmers

Has the merging thingy again.
Looks like I have missed that in my initial review.

```suggestion
          Whether to enable minipro and its udev rules.
          Users of the `plugdev` group can interact with connected MiniPRO chip programmers.
```
