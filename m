From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassette-framework: init at 0.2.0
Date: Sat, 08 Feb 2025 23:51:16 +0000
Message-ID: <380406.rc1947975236@nixpkgs.nixlore.dev>
In-Reply-To: <380406.patch.1d702cf8cb37@nixpkgs.nixlore.dev>
References: <380406@nixpkgs.nixlore.dev> <380406.patch.1d702cf8cb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380406#discussion_r1947975236
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cassette-framework/package.nix b/pkgs/by-name/ca/cassette-framework/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fraawlen/cassette";
> +    description = "POSIX application framework with a cassette-futurism aesthetic UI";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ fccapria ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/fraawlen/cassette";
    description = "POSIX application framework with a cassette-futurism aesthetic UI";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ fccapria ];
  };
```
