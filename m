From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedify: init at 15.6.4-12495
Date: Tue, 22 Jul 2025 21:46:45 +0000
Message-ID: <415937.rc2223892180@nixpkgs.nixlore.dev>
In-Reply-To: <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
References: <415937@nixpkgs.nixlore.dev> <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415937#discussion_r2223892180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://speedify.com/";
> +    description = "Use multiple internet connections in parallel";
> +    longDescription = "Combine multiple internet connections (Wi-Fi, 4G, 5G, Ethernet, Starlink, Satellite, and more) to improve the stability, speed, and security of your online experiences
> +      Check corresponding option {option}`services.speedify.enable`";

```suggestion
    longDescription = ''
      Combine multiple internet connections (Wi-Fi, 4G, 5G, Ethernet, Starlink, Satellite, and more)
      to improve the stability, speed, and security of your online experiences.
      Check corresponding option {option}`services.speedify.enable`
    '';
```
