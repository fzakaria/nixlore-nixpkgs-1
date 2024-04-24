From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] junest: init at 7.4.8
Date: Wed, 24 Apr 2024 09:41:32 +0000
Message-ID: <305418.rc1577603133@nixpkgs.nixlore.dev>
In-Reply-To: <305418@nixpkgs.nixlore.dev>
References: <305418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305418#discussion_r1577603133
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/junest/default.nix b/pkgs/os-specific/linux/junest/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "7.4.8";
> +  pname = "junest";
> +  src = fetchFromGitHub {
> +    owner = "fsquillace";
> +    repo = "junest";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-9yrQ721fHUxXEZ0mh27SB8yoUH67ltOktUq3kr4qrBc=";

```suggestion
    hash = "sha256-9yrQ721fHUxXEZ0mh27SB8yoUH67ltOktUq3kr4qrBc=";
```

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
