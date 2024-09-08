From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inv-sig-helper: init at 0-unstable-2024-08-17
Date: Sun, 08 Sep 2024 09:57:42 +0000
Message-ID: <340384.rc1749164808@nixpkgs.nixlore.dev>
In-Reply-To: <340384.patch.174a21e26a81@nixpkgs.nixlore.dev>
References: <340384@nixpkgs.nixlore.dev> <340384.patch.174a21e26a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340384#discussion_r1749164808
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ];
> +
> +  meta = {
> +    description = "Rust service that decrypts YouTube signatures and manages player information";
> +    homepage = "https://github.com/iv-org/inv_sig_helper";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    mainProgram = "inv-sig-helper";

```suggestion
    mainProgram = "inv_sig_helper_rust";
```
