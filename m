From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-judge: init at 1.8.0
Date: Sat, 11 Nov 2023 10:50:33 +0000
Message-ID: <266576.rc1390199900@nixpkgs.nixlore.dev>
In-Reply-To: <266576.patch.3290ef648d2c@nixpkgs.nixlore.dev>
References: <266576@nixpkgs.nixlore.dev> <266576.patch.3290ef648d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266576#discussion_r1390199900
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-judge/package.nix b/pkgs/by-name/go/go-judge/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  CGO_ENABLED = 0;
> +
> +  meta = with lib; {
> +    description = "High performance sandbox service based on container technologies";
> +    homepage = "https://github.com/criyle/go-judge";
> +    license = licenses.mit;

```suggestion
    license = licenses.mit;
    mainProgram = "go-judge";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
