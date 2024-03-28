From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Thu, 28 Mar 2024 15:21:19 +0000
Message-ID: <299777.rc1543162558@nixpkgs.nixlore.dev>
In-Reply-To: <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev> <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#discussion_r1543162558
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +}:
> +
> +let
> +  srcs = builtins.fromJSON (builtins.readFile ./srcs.json);
> +in
> +stdenv.mkDerivation rec {
> +  pname = "ida-free";
> +  version = "v8.4.240320sp1";

```suggestion
  version = "8.4.240320";
```

Also `ida-free: init at v8.4.240320sp1` -> `ida-free: init at 8.4.240320` in the commit message.
