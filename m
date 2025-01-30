From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-nautilus: init at 0-unstable-2024-09-11
Date: Thu, 30 Jan 2025 07:01:28 +0000
Message-ID: <372211.rc1935097977@nixpkgs.nixlore.dev>
In-Reply-To: <372211.patch.fdf6cff147a6@nixpkgs.nixlore.dev>
References: <372211@nixpkgs.nixlore.dev> <372211.patch.fdf6cff147a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372211#discussion_r1935097977
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-nautilus/package.nix b/pkgs/by-name/co/code-nautilus/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "u10laS3BwUVCJYlQ6WivU7o/sFFv6cTeV+uxBEdD7oA=";
> +  };
> +
> +  buildInputs = [
> +    nautilus-python
> +    python3.pkgs.pygobject3
> +  ];
> +

```suggestion
  propagatedBuildInputs = [ nautilus-python ];
```
Not entirely sure if this is correct.
