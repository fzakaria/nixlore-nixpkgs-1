From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Mon, 05 May 2025 13:25:57 +0000
Message-ID: <381375.rc2073446724@nixpkgs.nixlore.dev>
In-Reply-To: <381375.patch.5acdacbfcf56@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.patch.5acdacbfcf56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r2073446724
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dump1090-fa.md b/nixos/modules/services/misc/dump1090-fa.md
> @@ -0,0 +1,29 @@
> [...]
> +
> +  services.nginx = {
> +    enable = true;
> +    virtualHosts."dump1090-fa" = {
> +      listen = [{
> +        addr = "127.0.0.1";
> +        port = 8080;
> +      }];

```suggestion
```

It'd even keep it more concise, people can check the nginx options if they want a custom bind address / port.
