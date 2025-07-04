From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: 3.113 -> 3.113.1
Date: Fri, 04 Jul 2025 10:26:48 +0000
Message-ID: <422259.rc2184985217@nixpkgs.nixlore.dev>
In-Reply-To: <422259.rc2184453961@nixpkgs.nixlore.dev>
References: <422259@nixpkgs.nixlore.dev> <422259.rc2184453961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422259#discussion_r2184985217
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cacert/package.nix b/pkgs/by-name/ca/cacert/package.nix
> @@ -23,7 +23,7 @@ let
>      lib.concatStringsSep "\n\n" extraCertificateStrings
>    );
>  
> -  srcVersion = "3.113";
> +  srcVersion = "3.113.1";

Let the record show, that I used 

```
 nix-update --build --commit cacert --version 3.113.1
```

And this was the result. :melting_face: 

Thanks for being so attentive.
