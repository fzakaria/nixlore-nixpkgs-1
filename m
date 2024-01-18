From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fennel-ls: init at 0.1.0
Date: Thu, 18 Jan 2024 00:42:23 +0000
Message-ID: <281653.rc1456676188@nixpkgs.nixlore.dev>
In-Reply-To: <281653.r1828486917@nixpkgs.nixlore.dev>
References: <281653@nixpkgs.nixlore.dev> <281653.r1828486917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281653#discussion_r1456676188
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fennel-ls/default.nix b/pkgs/development/tools/language-servers/fennel-ls/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  buildInputs = [ lua luaPackages.fennel];
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "fennel language server";

I think this could need a small touch. How about something like this (taken from the repo)?

```suggestion
    description = "A language server for intelligent editing of the Fennel Programming Language";
```
