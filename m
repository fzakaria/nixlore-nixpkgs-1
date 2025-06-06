From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lazpaint:_7.2.2-unstable-2024-01-23_=E2=86=92_7?= =?utf-8?q?.3?=
Date: Fri, 06 Jun 2025 04:37:26 +0000
Message-ID: <412180.rc2131482164@nixpkgs.nixlore.dev>
In-Reply-To: <412180.patch.6cad81fed55a@nixpkgs.nixlore.dev>
References: <412180@nixpkgs.nixlore.dev> <412180.patch.6cad81fed55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412180#discussion_r2131482164
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazpaint/package.nix b/pkgs/by-name/la/lazpaint/package.nix
> @@ -14,25 +14,25 @@ let
> [...]
>    bgracontrols = fetchFromGitHub {
>      owner = "bgrabitmap";
>      repo = "bgracontrols";
> -    rev = "v8.0";
> -    hash = "sha256-5L05eGVN+xncd0/0XLFN6EL2ux4aAOsiU0BMoy0dKgg=";
> +    tag = "v9.0.2";
> +    hash = "sha256-HqX9n4VpOyMwTz3fTweTTqzW+jA2BU62mm/X7Iwjd/8=";
>    };

Maybe we can put these two in `finalAttrs` so they are overridable?
