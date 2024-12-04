From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chicago95: init at 3.0.1
Date: Wed, 04 Dec 2024 21:24:38 +0000
Message-ID: <335968.rc1870298988@nixpkgs.nixlore.dev>
In-Reply-To: <335968.patch.315ea55a65a7@nixpkgs.nixlore.dev>
References: <335968@nixpkgs.nixlore.dev> <335968.patch.315ea55a65a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335968#discussion_r1870298988
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chicago95/package.nix b/pkgs/by-name/ch/chicago95/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Windows 95 theme for GTK";
> +    homepage = "https://github.com/grassmunk/Chicago95";
> +    license = with lib.licenses; [

Let's add the changelog entry, too:

```suggestion
    changelog = "https://github.com/grassmunk/Chicago95/releases/tag/v${version}";
    license = with lib.licenses; [
```
