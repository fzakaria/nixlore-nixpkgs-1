From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idmail: init at 1.0.1
Date: Tue, 18 Feb 2025 19:38:37 +0000
Message-ID: <382928.rc1960470816@nixpkgs.nixlore.dev>
In-Reply-To: <382928.patch.2484fd54d1df@nixpkgs.nixlore.dev>
References: <382928@nixpkgs.nixlore.dev> <382928.patch.2484fd54d1df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382928#discussion_r1960470816
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    wrapProgram $out/bin/idmail --set LEPTOS_SITE_ROOT $out/share/site
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Email alias and account management interface for self-hosted mailservers";
> +    homepage = "https://github.com/oddlama/idmail";

```suggestion
    homepage = "https://github.com/oddlama/idmail";
    changelog = "https://github.com/oddlama/idmail/releases/tag/v${version}";
```
