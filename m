From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfv: init at 3.1.0
Date: Mon, 25 Nov 2024 21:13:54 +0000
Message-ID: <356778.rc1857353988@nixpkgs.nixlore.dev>
In-Reply-To: <356778.r2459649235@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev> <356778.r2459649235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778#discussion_r1857353988
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfv/default.nix b/pkgs/development/python-modules/cfv/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "cfv-project";
> +    repo = "cfv";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1wxf30gsijsdvhv5scgkq0bqi8qi4dgs9dwppdrca5wxgy7a8sn5";
> +  };
> +
> +  meta = {
> +    description = "cfv is a utility to test and create a wide range of checksum verification files";

```suggestion
    description = "Utility to verify and create a wide range of checksums";
```
Description should not repeat package name.
