From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glas: init at 0.2.2
Date: Tue, 26 Mar 2024 13:23:33 +0000
Message-ID: <298321.rc1539222308@nixpkgs.nixlore.dev>
In-Reply-To: <298321.patch.d203755d1491@nixpkgs.nixlore.dev>
References: <298321@nixpkgs.nixlore.dev> <298321.patch.d203755d1491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298321#discussion_r1539222308
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glas/package.nix b/pkgs/by-name/gl/glas/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    $out/bin/glas --help > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    description = "A language server for the Gleam programming language.";
> +    homepage = "https://github.com/maurobalbi/glas";
> +    changelog = "https://github.com/maurobalbi/glas/tag/v${version}";
> +    license = with lib.licenses; [

```suggestion
    license = with licenses; [
```
`lib`attributes are already in scope
