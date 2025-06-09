From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaperglot-cli: init at 0-unstable-2025-05-27
Date: Mon, 09 Jun 2025 14:57:41 +0000
Message-ID: <411617.rc2135885849@nixpkgs.nixlore.dev>
In-Reply-To: <411617.patch.73052f6867b4@nixpkgs.nixlore.dev>
References: <411617@nixpkgs.nixlore.dev> <411617.patch.73052f6867b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411617#discussion_r2135885849
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shaperglot-cli/package.nix b/pkgs/by-name/sh/shaperglot-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ];
> +  };
> +
> +  meta = with lib; {
> +    description = "Test font files for language support";
> +    homepage = "https://github.com/googlefonts/shaperglot";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [

```suggestion
  meta = {
    description = "Test font files for language support";
    homepage = "https://github.com/googlefonts/shaperglot";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
```
