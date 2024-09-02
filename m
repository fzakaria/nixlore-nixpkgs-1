From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melodeon: init at 0.4.1
Date: Mon, 02 Sep 2024 13:51:14 +0000
Message-ID: <337782.rc1740956846@nixpkgs.nixlore.dev>
In-Reply-To: <337782.r2275717243@nixpkgs.nixlore.dev>
References: <337782@nixpkgs.nixlore.dev> <337782.r2275717243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337782#discussion_r1740956846
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/melodeon/default.nix b/pkgs/applications/audio/melodeon/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "sha256-k74iJ3tmkMGUh4f538tjD7cv4ZXxm3x6M/d5HU25yPQ=";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [
> +    qtbase
> +    qtwebengine
> +  ];

```suggestion
  ];
  
```
