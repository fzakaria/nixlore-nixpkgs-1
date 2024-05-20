From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-hl3170cdw: init at 1.1.4-0
Date: Mon, 20 May 2024 22:12:03 +0000
Message-ID: <305014.rc1607344335@nixpkgs.nixlore.dev>
In-Reply-To: <305014.patch.a2a19c2144df@nixpkgs.nixlore.dev>
References: <305014@nixpkgs.nixlore.dev> <305014.patch.a2a19c2144df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305014#discussion_r1607344335
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix b/pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +      --replace-fail /usr/share/cups/model/Brother "$out/share/cups/model/Brother"
> +
> +    wrapProgram $out/lib/cups/filter/brother_lpdwrapper_${model} \
> +      --prefix PATH ":" ${ lib.makeBinPath [ coreutils psutils gnused gnugrep ] }
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://www.brother.com/";

```suggestion
    homepage = "https://www.brother.com/";
```
