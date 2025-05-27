From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] niimprint: init at 0.1.0
Date: Tue, 27 May 2025 17:39:14 +0000
Message-ID: <409562.rc2109795214@nixpkgs.nixlore.dev>
In-Reply-To: <409562.patch.cb71a6a1cbaa@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev> <409562.patch.cb71a6a1cbaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562#discussion_r2109795214
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --add-flags "-m niimprint"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Command line tool to print to Niimbot label printers";
> +    homepage = "https://github.com/AndBondStyle/niimprint";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

You probably meant
```suggestion
    maintainers = with maintainers; [ nicodemus26 ];
```
