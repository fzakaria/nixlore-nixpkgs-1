From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gembro: init at unstable-2022-01-25
Date: Tue, 09 Apr 2024 10:17:43 +0000
Message-ID: <301308.rc1557387424@nixpkgs.nixlore.dev>
In-Reply-To: <301308.patch.4dbea6faaa24@nixpkgs.nixlore.dev>
References: <301308@nixpkgs.nixlore.dev> <301308.patch.4dbea6faaa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301308#discussion_r1557387424
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gembro/package.nix b/pkgs/by-name/ge/gembro/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorHash = "sha256-EiDG2iWtkMTokQBsmd2vfUSHz6Jf98V2Yj3nU76sKPc=";
> +
> +  meta = with lib; {
> +    description = "A mouse-driven CLI Gemini client with Gopher support";
> +    mainProgram = "gembro";
> +    homepage = "https://git.sr.ht/~rafael/gembro";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

Don't use `licenses.gpl3`, it's deprecated
