From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] loot: init at 0.23.0
Date: Mon, 02 Dec 2024 06:52:22 +0000
Message-ID: <271028.rc1865312653@nixpkgs.nixlore.dev>
In-Reply-To: <271028.patch.dc22d1a161ce@nixpkgs.nixlore.dev>
References: <271028@nixpkgs.nixlore.dev> <271028.patch.dc22d1a161ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271028#discussion_r1865312653
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +  outputs = [ "out" "dev" "doc" ];
> +
> +  passthru = { inherit esplugin libloadorder loot-condition-interpreter; };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/loot/libloot";
> +    description = "A C++ library for accessing LOOT's metadata and sorting functionality";

```suggestion
    description = "C++ library for accessing LOOT's metadata and sorting functionality";
```
