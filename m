From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minifox: init at 0.13
Date: Tue, 05 Nov 2024 14:35:07 +0000
Message-ID: <280265.rc1829464732@nixpkgs.nixlore.dev>
In-Reply-To: <280265.patch.8476e4c188a1@nixpkgs.nixlore.dev>
References: <280265@nixpkgs.nixlore.dev> <280265.patch.8476e4c188a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280265#discussion_r1829464732
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minifox/package.nix b/pkgs/by-name/mi/minifox/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://openfoxwq.github.io/";
> +    description = "MiniFox third party unofficial client for Fox Go server";
> +    platforms = platforms.linux;
> +    mainProgram = "minifox";
> +    maintainers = [ maintainers.mcoll ];

```suggestion
  meta = {
    homepage = "https://openfoxwq.github.io/";
    description = "MiniFox third party unofficial client for Fox Go server";
    platforms = lib.platforms.linux;
    mainProgram = "minifox";
    maintainers = [ lib.maintainers.mcoll ];
```
