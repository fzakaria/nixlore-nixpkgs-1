From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Fri, 10 May 2024 09:30:13 +0000
Message-ID: <305538.rc1596520041@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1596493152@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1596493152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1596520041
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,191 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +    autoreconfHook
> +  ];
> +  buildInputs =
> +    [

I use nixfmt-rfc-style to format all my nix code.
The difference between them was made by it.
Should I change then into the same format forcely?
