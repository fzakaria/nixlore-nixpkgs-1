From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Tue, 07 May 2024 12:22:24 +0000
Message-ID: <309156.rc1592391269@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1592391269
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,438 @@
> [...]
> +  meta = {
> +    maintainers = with lib.maintainers; [ moraxyc ];
> +  };
> +
> +  options = {
> +    services.alist = {
> +      enable = lib.mkEnableOption "alist, a file list program";
> +      debug = lib.mkEnableOption "start alist with debug mode";

```suggestion
      debug = lib.mkEnableOption "debug mode of alist";
```

Keep in mind `mkEnableOption` is "Whether to enable"
