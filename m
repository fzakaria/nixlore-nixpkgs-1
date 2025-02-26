From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 19:38:25 +0000
Message-ID: <384740.rc1972268758@nixpkgs.nixlore.dev>
In-Reply-To: <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1972268758
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      Room Arranger is 3D room / apartment / floor planner with simple user interface.
> +      Free for 30 days. Updates are free.
> +    '';
> +    homepage = "https://www.roomarranger.com/";
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ bellackn ];
> +    mainProgram = "roomarranger";

```suggestion
    mainProgram = "roomarranger";
    sourceProvenance = lib.sourceTypes.binaryNativeCode;
```

See: https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance
