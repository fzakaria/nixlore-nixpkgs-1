From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efmt: init at 0.18.2
Date: Wed, 30 Oct 2024 10:11:10 +0000
Message-ID: <341138.rc1822285014@nixpkgs.nixlore.dev>
In-Reply-To: <341138.patch.723e7d019f49@nixpkgs.nixlore.dev>
References: <341138@nixpkgs.nixlore.dev> <341138.patch.723e7d019f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341138#discussion_r1822285014
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efmt/package.nix b/pkgs/by-name/ef/efmt/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = {
> +    description = "Erlang code formatter";
> +    homepage = "https://github.com/sile/efmt";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ haruki7049 ];

```suggestion
    maintainers = with lib.maintainers; [ haruki7049 ];
    mainProgram = "efmt";
```
