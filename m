From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Sun, 03 Nov 2024 03:47:18 +0000
Message-ID: <312995.rc1826897331@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.602605237b42@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.602605237b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1826897331
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lh3/fermi2";
> +    description = "Successor of fermi, a whole genome de novo assembler based on the FMD-index for large genomes ";
> +    mainProgram = "fermi2";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ apraga ];

```suggestion
  meta = {
    homepage = "https://github.com/lh3/fermi2";
    description = "Successor of fermi, a whole genome de novo assembler based on the FMD-index for large genomes ";
    mainProgram = "fermi2";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ apraga ];
```
