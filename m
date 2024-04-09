From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Tue, 09 Apr 2024 04:39:58 +0000
Message-ID: <302495.rc1556878364@nixpkgs.nixlore.dev>
In-Reply-To: <302495@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#discussion_r1556878364
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sss/package.nix b/pkgs/by-name/ss/sss/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [fontconfig freetype libxcb];
> +
> +  meta = with lib; {
> +    description = "A CLI/Lib to take amazing screenshot of code or screen";
> +    mainProgram = "sss";
> +    homepage = "https://github.com/SergioRibera/sss";
> +    license = with licenses; [asl20 mit];

```suggestion
    license = with licenses; [ asl20 mit ];
```
