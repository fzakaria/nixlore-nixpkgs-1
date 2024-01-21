From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: 24.1.2 -> 24.1.4
Date: Sun, 21 Jan 2024 05:31:03 +0000
Message-ID: <282474.rc1460721065@nixpkgs.nixlore.dev>
In-Reply-To: <282474.patch.f2f0e24f7cde@nixpkgs.nixlore.dev>
References: <282474@nixpkgs.nixlore.dev> <282474.patch.f2f0e24f7cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282474#discussion_r1460721065
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -19,14 +19,14 @@
>  let
>    pname = "qownnotes";
>    appname = "QOwnNotes";
> -  version = "24.1.2";
> +  version = "24.1.4";
>  in
>  stdenv.mkDerivation {
>    inherit pname appname version;

```suggestion
  inherit pname version;
```
