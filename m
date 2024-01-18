From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: document the default working directory
Date: Thu, 18 Jan 2024 09:45:22 +0000
Message-ID: <281681.rc1457184536@nixpkgs.nixlore.dev>
In-Reply-To: <281681.patch.00bcf40e60c2@nixpkgs.nixlore.dev>
References: <281681@nixpkgs.nixlore.dev> <281681.patch.00bcf40e60c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281681#discussion_r1457184536
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -36,8 +36,18 @@ in {
>      type = types.path;
>      default = "${pkgs.xterm}/bin/xterm";
>      defaultText = literalExpression ''"''${pkgs.xterm}/bin/xterm"'';
> +    example = literalExpression ''
> +      pkgs.writeShellScript "cage-program" \'\'

[doc](https://nixos.org/manual/nix/stable/language/values.html?highlight=escape#type-string)

```suggestion
      pkgs.writeShellScript "cage-program" '''
```
