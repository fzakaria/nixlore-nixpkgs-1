From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ted: enable on darwin
Date: Wed, 04 Jun 2025 13:35:24 +0000
Message-ID: <413439.rc2126624246@nixpkgs.nixlore.dev>
In-Reply-To: <413439.patch.86710a779c0c@nixpkgs.nixlore.dev>
References: <413439@nixpkgs.nixlore.dev> <413439.patch.86710a779c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413439#discussion_r2126624246
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
> @@ -110,9 +114,8 @@ stdenv.mkDerivation rec {
>        Acrobat PDF converter.
>      '';
>      homepage = "https://nllgg.nl/Ted/";

```suggestion
    homepage = "https://ftp.nluug.nl/pub/editors/ted/";
```
Original homepage is a 404.
