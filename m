From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mymake: init at 2.3.6
Date: Sat, 09 Aug 2025 09:36:27 +0000
Message-ID: <396582.rc2264633371@nixpkgs.nixlore.dev>
In-Reply-To: <396582.patch.e8f196e4f04e@nixpkgs.nixlore.dev>
References: <396582@nixpkgs.nixlore.dev> <396582.patch.e8f196e4f04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396582#discussion_r2264633371
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mymake/package.nix b/pkgs/by-name/my/mymake/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    install -Dm755 mm $out/bin/mm
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Tool for compiling and running programs with minimal configuration.";

```suggestion
    description = "Tool for compiling and running programs with minimal configuration";
```
Not end with a period (or any punctuation for that matter).
