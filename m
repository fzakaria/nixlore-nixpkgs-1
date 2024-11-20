From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decktape: init at 3.14.0
Date: Wed, 20 Nov 2024 20:51:48 +0000
Message-ID: <357118.rc1850965803@nixpkgs.nixlore.dev>
In-Reply-To: <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
References: <357118@nixpkgs.nixlore.dev> <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357118#discussion_r1850965803
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  name = "decktape";
> +  version = "3.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "astefanutti";
> +    repo = "decktape";
> +    rev = "v{version}";
> +    sha256 = "sha256-V7JoYtwP7iQYFi/WhFpkELs7mNKF6CqrMyjWhxLkcTA=";

```suggestion
    hash = "sha256-V7JoYtwP7iQYFi/WhFpkELs7mNKF6CqrMyjWhxLkcTA=";
```
