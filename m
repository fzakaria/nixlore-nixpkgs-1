From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yew-fmt: init at 0.5.3
Date: Tue, 11 Feb 2025 02:09:19 +0000
Message-ID: <380912.rc1950142637@nixpkgs.nixlore.dev>
In-Reply-To: <380912.patch.ae7d0f89fa47@nixpkgs.nixlore.dev>
References: <380912@nixpkgs.nixlore.dev> <380912.patch.ae7d0f89fa47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380912#discussion_r1950142637
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = false;
> +  useFetchCargoVendor = true;
> +
> +  meta = with lib; {
> +    description = "Code formatter for the Yew framework";
> +    mainProgram = "yew-fmt";
> +    homepage = "https://github.com/its-the-shrimp/yew-fmt";
> +    license = with licenses; [ mit ];

```suggestion
    license = lib.licenses.mit;
```
