From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] em100: init at 0-unstable-2024-11-14
Date: Sat, 23 Nov 2024 13:09:52 +0000
Message-ID: <355998.rc1855191648@nixpkgs.nixlore.dev>
In-Reply-To: <355998.patch.313065f7f41e@nixpkgs.nixlore.dev>
References: <355998@nixpkgs.nixlore.dev> <355998.patch.313065f7f41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355998#discussion_r1855191648
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/em100/package.nix b/pkgs/by-name/em/em100/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  libusb1,
> +  pkg-config,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "em100";
> +  version = "unstable-2024-11-14";

```suggestion
  version = "0-unstable-2024-11-14";
```

That's the conventional format to use.
