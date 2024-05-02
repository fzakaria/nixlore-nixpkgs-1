From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: 0.4.2 -> 0.6.0
Date: Thu, 02 May 2024 12:26:12 +0000
Message-ID: <308506.rc1587549226@nixpkgs.nixlore.dev>
In-Reply-To: <308506.patch.bf056df8071e@nixpkgs.nixlore.dev>
References: <308506@nixpkgs.nixlore.dev> <308506.patch.bf056df8071e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308506#discussion_r1587549226
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -8,14 +8,14 @@ let
> [...]
>    inherit pname version;
>  
>    src = fetchFromGitHub {
>      owner = "bergercookie";
>      repo = "asm-lsp";
> -    rev = "v${version}";
> -    hash = "sha256-EGgYOU6y23ULjnMGNjYhgF0JMPgvRuQ4UOWqwJxhBpU=";
> +    rev = "0a27456"; # tag v0.6.0 seems to be outaded

Use the full commit hash here, `0a274567e908c1ae293300c177c0b62ccd454720` instead of `0a27456`
