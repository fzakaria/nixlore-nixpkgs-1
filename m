From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at 0.12
Date: Thu, 04 Jul 2024 04:21:06 +0000
Message-ID: <324068.rc1665093915@nixpkgs.nixlore.dev>
In-Reply-To: <324068.patch.20788f0673f8@nixpkgs.nixlore.dev>
References: <324068@nixpkgs.nixlore.dev> <324068.patch.20788f0673f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324068#discussion_r1665093915
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Visual editor for open FPGA boards";
> +    homepage = "https://github.com/FPGAwars/icestudio";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ imadnyc jleightcap amerino ];
> +    mainProgram = "icestudio";
> +    platforms = ["x86_64-linux"];

```suggestion
    platforms = ["x86_64-linux"];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
