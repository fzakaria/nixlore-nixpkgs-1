From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] one-trick-keys: init at 1.0.0
Date: Thu, 24 Oct 2024 07:17:27 +0000
Message-ID: <295402.rc1814404917@nixpkgs.nixlore.dev>
In-Reply-To: <295402.patch.18d8d4f39dbc@nixpkgs.nixlore.dev>
References: <295402@nixpkgs.nixlore.dev> <295402.patch.18d8d4f39dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295402#discussion_r1814404917
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-trick-keys/package.nix b/pkgs/by-name/on/one-trick-keys/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +, libX11
> +, libXcursor
> +, xcbutilwm
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "one-trick-keys";
> +  version = "1.0.0";

```suggestion
  version = "1.0.1";
```
1.0.0 does not compile with Rust 1.80
