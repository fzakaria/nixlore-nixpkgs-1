From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Mon, 06 Jan 2025 19:14:54 +0000
Message-ID: <331580.rc1904539091@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1903101812@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1903101812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1904539091
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -127,8 +136,11 @@ in
> [...]
>      extraArgs = mkOption {
>        type = types.listOf types.str;
> -      default = [];
> -      example = [ "-g" "--prefer '(^|/)(java|chromium)$'" ];
> +      default = [ ];
> +      example = [
> +        "-g"
> +        "--prefer '(^|/)(java|chromium)$'"

@oxalica this needs a release note and the example fixed
