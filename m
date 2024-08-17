From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bato: init at 0.1.7
Date: Sat, 17 Aug 2024 09:10:34 +0000
Message-ID: <335246.rc1720745122@nixpkgs.nixlore.dev>
In-Reply-To: <335246.patch.c39e28cef834@nixpkgs.nixlore.dev>
References: <335246@nixpkgs.nixlore.dev> <335246.patch.c39e28cef834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335246#discussion_r1720745122
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bato/package.nix b/pkgs/by-name/ba/bato/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  buildInputs = [ libnotify ];
> +
> +  meta = {
> +    description = "Small program to send battery notifications";
> +    homepage = "https://github.com/doums/bato";
> +    changelog = "https://github.com/doums/bato/releases/tag/v0.1.7";

```suggestion
    changelog = "https://github.com/doums/bato/releases/tag/v${version}";
```
