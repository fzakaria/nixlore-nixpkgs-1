From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager-receiver: 2025.5.21 -> 2025.7.2
Date: Wed, 02 Jul 2025 19:32:03 +0000
Message-ID: <421872.rc2180830303@nixpkgs.nixlore.dev>
In-Reply-To: <421872.rc2180751459@nixpkgs.nixlore.dev>
References: <421872@nixpkgs.nixlore.dev> <421872.rc2180751459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421872#discussion_r2180830303
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
> @@ -2,27 +2,35 @@
> [...]
> -  vendorHash = "sha256-ZM7qA73fPPRgs378uDQoYs32e7i8LmBjqZ7RjzWEW28=";
> +  vendorHash = "sha256-+tkxK3h6N45XA4OvdNYrRFNbqJLGflY2v8oF36Gpwm4=";
> +
> +  env.CGO_ENABLED = "0";
>  
>    ldflags = [
>      "-s"
> -    "-w"

Hi,

Yes i can elaborate this point.
Sorry  thought you remembered this point because we discussed it.
Is new feature from go : https://tip.golang.org/doc/go1.22#linker

Best Regards
