From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Tue, 12 Nov 2024 15:40:13 +0000
Message-ID: <350552.rc1838326501@nixpkgs.nixlore.dev>
In-Reply-To: <350552.r2429969632@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev> <350552.r2429969632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#discussion_r1838326501
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  meta = {
> +    description = "Minimal, functional, and customizable user-focused FOSS web browser based on Chromium";
> +    homepage = "https://getcatalyst.eu.org";
> +    license = lib.licenses.mit;
> +    mainProgram = "catalyst";
> +    maintainers = with lib.maintainers; [ jdev082 ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```
