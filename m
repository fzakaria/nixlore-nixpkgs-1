From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leftwm-theme: init at 0.1.2, leftwm-config: init at a9f2f21ece3a01d6c36610295ae3163644d3f99e
Date: Thu, 06 Jun 2024 15:16:15 +0000
Message-ID: <317279.rc1629737776@nixpkgs.nixlore.dev>
In-Reply-To: <317279.patch.6b79d3caad26@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev> <317279.patch.6b79d3caad26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279#discussion_r1629737776
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-config/package.nix b/pkgs/by-name/le/leftwm-config/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "a9f2f21ece3a01d6c36610295ae3163644d3f99e";
> +
> +  src = fetchFromGitHub {
> +    owner = "leftwm";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-wyb/26EyNyBJeTDUvnMxlMiQjaCGBES8t4VteNY1I/A=";
> +  };

```suggestion
  version = "0-unstable-2024-03-23";

  src = fetchFromGitHub {
    owner = "leftwm";
    repo = "leftwm-config";
    rev = "a9f2f21ece3a01d6c36610295ae3163644d3f99e";
    sha256 = "sha256-wyb/26EyNyBJeTDUvnMxlMiQjaCGBES8t4VteNY1I/A=";
  };
```
