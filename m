From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm-go: init at 0.16.0
Date: Sun, 25 Feb 2024 00:24:35 +0000
Message-ID: <291216.rc1501718960@nixpkgs.nixlore.dev>
In-Reply-To: <291216.patch.3b0e6fce08a4@nixpkgs.nixlore.dev>
References: <291216@nixpkgs.nixlore.dev> <291216.patch.3b0e6fce08a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291216#discussion_r1501718960
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fm-go/package.nix b/pkgs/by-name/fm/fm-go/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoModule {
> +  inherit pname version src vendorHash;
> +
> +  meta = {
> +    homepage = "https://github.com/mistakenelf/fm";
> +    description = "A terminal based file manager";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ AndersonTorres ];

```suggestion
    maintainers = with lib.maintainers; [ AndersonTorres ];
    mainProgram = "fm";
```
