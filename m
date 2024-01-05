From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Fri, 05 Jan 2024 13:46:20 +0000
Message-ID: <278907.rc1442908973@nixpkgs.nixlore.dev>
In-Reply-To: <278907.r1805976914@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev> <278907.r1805976914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1442908973
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Tiny fast portable webserver (in a zip executable) that runs on six operating systems, batteries included: Lua-scripting & SQLite embedded.";
> +    license = "free"; # https://github.com/jart/cosmopolitan/blob/master/LICENSE + indirectly uses MIT, BSD-2, BSD-3, zlib
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    homepage = "https://redbean.dev";
> +    maintainers = with maintainers; [ coderofsalvation ];
> +    platforms = [ "i686-linux" "x86_64-linux" "x86_64-windows"  "i686-windows" "x86_64-darwin" ];

Formatting error here too.
```suggestion
    platforms = [ "i686-linux" "x86_64-linux" "x86_64-windows" "i686-windows" "x86_64-darwin" ];
```
