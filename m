From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauri-beta: init at 2.0.0-beta.17
Date: Fri, 03 May 2024 14:56:54 +0000
Message-ID: <308819.rc1589324230@nixpkgs.nixlore.dev>
In-Reply-To: <308819.patch.3acf70a7b04b@nixpkgs.nixlore.dev>
References: <308819@nixpkgs.nixlore.dev> <308819.patch.3acf70a7b04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308819#discussion_r1589324230
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tauri/beta.nix b/pkgs/development/tools/rust/cargo-tauri/beta.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
> +    mainProgram = "cargo-tauri-beta";
> +    homepage = "https://tauri.app/";
> +    license = with licenses; [ asl20 /* or */ mit ];
> +    maintainers = with maintainers; [ dit7ya happysalada ];
> +  };
> +}

```suggestion
  meta = {
    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
    homepage = "https://tauri.app/";
    license = with lib.licenses; [ asl20 /* or */ mit ];
    mainProgram = "cargo-tauri-beta";
    maintainers = with lib.maintainers; [ dit7ya happysalada ];
  };
}
```
