From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmj2: init at 2.5.2-unstable-2023-06-27
Date: Tue, 07 Nov 2023 20:40:05 +0000
Message-ID: <265991.rc1385538224@nixpkgs.nixlore.dev>
In-Reply-To: <265991.r1718691965@nixpkgs.nixlore.dev>
References: <265991@nixpkgs.nixlore.dev> <265991.r1718691965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265991#discussion_r1385538224
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mmj2/default.nix b/pkgs/applications/editors/mmj2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      mmj2 is a proof assistant for the Metamath language. Metamath is a
> +      language that lets you express mathematical axioms and theorems. The proof
> +      assistant includes a GUI for creating proofs, proof verification tools,
> +      and grammatical/syntax analysis.
> +    '';
> +    homepage = "https://github.com/digama0/mmj2";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.all;
    mainProgram = "mmj2";
```
