From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buuf-icon-theme: init at 3.45
Date: Wed, 01 Nov 2023 21:37:34 +0000
Message-ID: <264867.rc1379358637@nixpkgs.nixlore.dev>
In-Reply-To: <264867.patch.072c69cc22f8@nixpkgs.nixlore.dev>
References: <264867@nixpkgs.nixlore.dev> <264867.patch.072c69cc22f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264867#discussion_r1379358637
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/buuf-icon-theme/default.nix b/pkgs/data/icons/buuf-icon-theme/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "buuf-icon-theme";
> +  version = "3.45";
> +
> +  src = fetchzip {
> +    url = "http://buuficontheme.free.fr/buuf3.45.tar.xz";
> +    sha256 = "sha256-TrUHW3W4fMR8esirEenKxV+cxnzjC5U0raPfutear+g=";

`hash` and SRI hashes are the way these are used these days.

```suggestion
    hash = "sha256-TrUHW3W4fMR8esirEenKxV+cxnzjC5U0raPfutear+g=";
```
