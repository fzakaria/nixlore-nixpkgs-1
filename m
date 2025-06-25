From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overpush: init at 0.4.3
Date: Wed, 25 Jun 2025 04:08:44 +0000
Message-ID: <419205.rc2165657340@nixpkgs.nixlore.dev>
In-Reply-To: <419205.rc2161512781@nixpkgs.nixlore.dev>
References: <419205@nixpkgs.nixlore.dev> <419205.rc2161512781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419205#discussion_r2165657340
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overpush/package.nix b/pkgs/by-name/ov/overpush/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  vendorHash = "sha256-iYG8WHMhr9Q3KozS9WiARN7+xfZXQOsy85f7upBLu2w=";
> +
> +  env.CGO_ENABLED = "0";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

> -s already implies -w, it's just redundant. Apologies for not being clear in the beginning

Ok is new feature from go : https://tip.golang.org/doc/go1.22#linker
