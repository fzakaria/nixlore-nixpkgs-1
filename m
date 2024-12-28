From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godini: init at 1.0.0, treegen: init at 1.1.0
Date: Sat, 28 Dec 2024 03:45:54 +0000
Message-ID: <368704.rc1898785174@nixpkgs.nixlore.dev>
In-Reply-To: <368704.rc1898781601@nixpkgs.nixlore.dev>
References: <368704@nixpkgs.nixlore.dev> <368704.rc1898781601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368704#discussion_r1898785174
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godini/package.nix b/pkgs/by-name/go/godini/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildGoModule rec {
> +  pname = "godini";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bilbilak";
> +    repo = "${pname}";
> +    rev = "v${version}";

I copied that straight out of the [documentation](https://nixos.org/manual/nixpkgs/stable/#sec-language-go) and it worked too! But I understand that `tag` is more accurate and it passed my test as well.
