From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netscanner: init at 0.4.1
Date: Mon, 11 Mar 2024 03:02:49 +0000
Message-ID: <294899.rc1519089727@nixpkgs.nixlore.dev>
In-Reply-To: <294899.rc1519084544@nixpkgs.nixlore.dev>
References: <294899@nixpkgs.nixlore.dev> <294899.rc1519084544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294899#discussion_r1519089727
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netscanner/package.nix b/pkgs/by-name/ne/netscanner/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    };
> +
> +    postPatch = ''
> +      ln -s ${./Cargo.lock} Cargo.lock
> +    '';
> +
> +    meta = {
> +      description = "Network scanner";

how about
```diff
+  description = "Network scanner with features like WiFi scanning, packetdump and more";
```
