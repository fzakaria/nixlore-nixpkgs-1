From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: 1.28.5 -> 1.33.0
Date: Mon, 21 Apr 2025 19:52:10 +0000
Message-ID: <400439.rc2052920698@nixpkgs.nixlore.dev>
In-Reply-To: <400439.rc2051964022@nixpkgs.nixlore.dev>
References: <400439@nixpkgs.nixlore.dev> <400439.rc2051964022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400439#discussion_r2052920698
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -7,27 +7,28 @@
> [...]
> -  ldFlags = [
> +  ldflags = [
>      "-s"
>      "-w"
> +    "-X main.Version=${version}"
> +  ];
> +
> +  patches = [

I'm not really sure what to do, I struggled with it the first time hence the disclaimer.
