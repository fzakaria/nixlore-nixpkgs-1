From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svndumpsanitizer: init at 2.0.7
Date: Thu, 22 Feb 2024 19:10:45 +0000
Message-ID: <282398.rc1499774338@nixpkgs.nixlore.dev>
In-Reply-To: <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
References: <282398@nixpkgs.nixlore.dev> <282398.patch.4fe80b57e386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282398#discussion_r1499774338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svndumpsanitizer/package.nix b/pkgs/by-name/sv/svndumpsanitizer/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 svndumpsanitizer -t $out/bin
> +    runHook postInstall
> +  '';
> +  meta = with lib; {
> +    description = "Alternative to svndumpfilter that discovers which nodes should actually be kept";
> +    homepage = "https://miria.homelinuxserver.org/svndumpsanitizer";

```suggestion
    homepage = "https://miria.homelinuxserver.org/svndumpsanitizer";
    downloagPage = "https://github.com/dsuni/svndumpsanitizer";
```
since I needed to manual construct that to check if the repo uses tags we might as well write it here
