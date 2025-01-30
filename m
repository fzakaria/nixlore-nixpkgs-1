From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adept: init at 2.1.1
Date: Thu, 30 Jan 2025 12:18:07 +0000
Message-ID: <377952.rc1935515790@nixpkgs.nixlore.dev>
In-Reply-To: <377952.patch.2d00d93a8d5d@nixpkgs.nixlore.dev>
References: <377952@nixpkgs.nixlore.dev> <377952.patch.2d00d93a8d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377952#discussion_r1935515790
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adept/package.nix b/pkgs/by-name/ad/adept/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = with lib; {
> +    description = "Combined array and automatic differentiation library in C++";
> +    homepage = "https://www.met.reading.ac.uk/clouds/adept/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [
> +      athas
> +    ];
> +  };

```suggestion
  meta = {
    description = "Combined array and automatic differentiation library in C++";
    homepage = "https://www.met.reading.ac.uk/clouds/adept/";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
      athas
    ];
  };
```
