From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precious: init at 0.9.0
Date: Tue, 17 Jun 2025 03:41:45 +0000
Message-ID: <417404.rc2151256751@nixpkgs.nixlore.dev>
In-Reply-To: <417404.patch.e0b9903b79fa@nixpkgs.nixlore.dev>
References: <417404@nixpkgs.nixlore.dev> <417404.patch.e0b9903b79fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417404#discussion_r2151256751
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/precious/package.nix b/pkgs/by-name/pr/precious/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = {
> +    description = "One code quality tool to rule them all";
> +    homepage = "https://github.com/houseabsolute/precious";
> +    changelog = "https://github.com/houseabsolute/precious/releases/tag/v${version}";
> +    mainProgram = "precious";
> +    maintainers = with lib.maintainers; [ abhisheksingh0x558 ];
> +    license = lib.licenses.mit;

```suggestion
    license = with lib.licenses; [
      mit # or
      asl20
    ];
```
