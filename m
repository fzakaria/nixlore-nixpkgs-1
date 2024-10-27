From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-agent: init at 0.18.0
Date: Sun, 27 Oct 2024 15:16:33 +0000
Message-ID: <351321.rc1818122102@nixpkgs.nixlore.dev>
In-Reply-To: <351321.patch.5af3612ee5ec@nixpkgs.nixlore.dev>
References: <351321@nixpkgs.nixlore.dev> <351321.patch.5af3612ee5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351321#discussion_r1818122102
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-agent/package.nix b/pkgs/by-name/ta/tabby-agent/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "^v([0-9.]+)$"
> +    ];
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/TabbyML/tabby";
> +    changelog = "https://github.com/TabbyML/tabby/releases/tag/v${finalAttrs.version}";
> +    description = "Language server used to communicate with Tabby server.";

```suggestion
    description = "Language server used to communicate with Tabby server";
```
