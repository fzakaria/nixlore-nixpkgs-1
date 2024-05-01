From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 06:00:21 +0000
Message-ID: <308152.rc1585922531@nixpkgs.nixlore.dev>
In-Reply-To: <308152.patch.8c89358d530a@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.patch.8c89358d530a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585922531
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gema/package.nix b/pkgs/by-name/ge/gema/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "General purpose text processing utility based on the concept of pattern matching.";
> +    homepage = "https://gema.sourceforge.net/";
> +    license = lib.licenses.mit;
> +    longDescription = "Reads an input file and copies it to an output file transforming the data as specified by the patterns defined by the user.";

My sincerest apologies for failing to communicate this better, @quag, `meta` attributes are not "strictly" sorted alphabetically as it does make much sense for `description` and `longDescription` to be next to each other.

```suggestion
    description = "General purpose text processing utility based on the concept of pattern matching.";
    longDescription = "Reads an input file and copies it to an output file transforming the data as specified by the patterns defined by the user.";
    homepage = "https://gema.sourceforge.net/";
    license = lib.licenses.mit;

```
