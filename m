From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vatprism: init at 0.3.5
Date: Fri, 26 Jul 2024 04:42:26 +0000
Message-ID: <329794.rc1692504794@nixpkgs.nixlore.dev>
In-Reply-To: <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
References: <329794@nixpkgs.nixlore.dev> <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329794#discussion_r1692504794
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      Virtual Air Traffic Simulation Network. VATprism allows users to explore
> +      available ATC services, connected pilots, Airports, Flight and Upper
> +      Information Regions and more!
> +    '';
> +    platforms = lib.platforms.linux;
> +    homepage = "https://vatprism.org/";
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "vatprism";

```suggestion
    description = "VATSIM map and data explorer";
    longDescription = ''
      VATprism is a VATSIM Map and VATSIM Data Explorer, VATSIM being the
      Virtual Air Traffic Simulation Network. VATprism allows users to explore
      available ATC services, connected pilots, Airports, Flight and Upper
      Information Regions and more!
    '';
    homepage = "https://vatprism.org/";
    mainProgram = "vatprism";
    license = lib.licenses.agpl3Plus;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ thepuzzlemaker ];
```

just some reordering
