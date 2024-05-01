From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Wed, 01 May 2024 04:12:06 +0000
Message-ID: <307856.rc1585860500@nixpkgs.nixlore.dev>
In-Reply-To: <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1585860500
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jesseduffield";
> +    repo = "horcrux";
> +    rev = "5e848abcca49a7ad359f5a24ef4ca7e0eda80889";
> +    hash = "sha256-YOu3qJadfyA6MKW8OFLr0pFjGMOgCGie2f8VbG79IY0=";
> +  };
> +
> +  vendorHash = null;

I haven't come across `vendorHash` being `null`, but see that many occurrences (~290) in nixpkgs. What are reasons for `vendorHash` being `null` in general and what is the motivation to do so for this package?
