From: "aftix" <aftix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nushellPlugins.hcl: init at 0.100.0
Date: Sat, 23 Nov 2024 23:20:26 +0000
Message-ID: <358184.rc1855290539@nixpkgs.nixlore.dev>
In-Reply-To: <358184.r2456505333@nixpkgs.nixlore.dev>
References: <358184@nixpkgs.nixlore.dev> <358184.r2456505333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358184#discussion_r1855290539
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Nushell plugin for parsing Hashicorp Configuration Language files";
> +    mainProgram = "nu_plugin_hcl";
> +    homepage = "https://github.com/yethal/nu_plugin_hcl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aftix ];
> +    platforms = with platforms; all;

```nix
platforms = platforms.all;
```
