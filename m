From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ra-multiplex: 0.2.2 -> 0.2.5
Date: Tue, 08 Oct 2024 14:59:56 +0000
Message-ID: <344462.rc1792048832@nixpkgs.nixlore.dev>
In-Reply-To: <344462.rc1787291537@nixpkgs.nixlore.dev>
References: <344462@nixpkgs.nixlore.dev> <344462.rc1787291537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344462#discussion_r1792048832
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ra-multiplex/default.nix b/pkgs/development/tools/rust/ra-multiplex/default.nix
> @@ -5,24 +5,24 @@
> [...]
> +  version = "0.2.5";
>  
>    src = fetchFromGitHub {
>      owner = "pr2502";
> -    repo = "ra-multiplex";
> -    rev = "dcb5f83890cb91016b0a1590cc1b732606bb6ec1";
> -    hash = "sha256-Hf4Gj9eXEP4gXiqNV4Jq0oiGLX3DtDF9At1feEZ+bUE=";
> +    repo = pname;

done. would you mind giving a pointer about why it is anti-pattern?
