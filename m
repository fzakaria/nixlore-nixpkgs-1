From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rp2: init at 1.5.0
Date: Thu, 24 Oct 2024 08:04:11 +0000
Message-ID: <297164.rc1814479360@nixpkgs.nixlore.dev>
In-Reply-To: <297164.patch.4f2ff352c128@nixpkgs.nixlore.dev>
References: <297164@nixpkgs.nixlore.dev> <297164.patch.4f2ff352c128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297164#discussion_r1814479360
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rp2/package.nix b/pkgs/by-name/rp/rp2/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      lxml
> +      nose
> +    ];
> +  };
> +in
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "rp2";
> +  version = "1.5.0";

```suggestion
  version = "1.7.0";
```
released by now
