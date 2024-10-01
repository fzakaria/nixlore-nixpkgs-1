From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Tue, 01 Oct 2024 20:55:13 +0000
Message-ID: <339059.rc1783522643@nixpkgs.nixlore.dev>
In-Reply-To: <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.patch.fcea60c49c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1783522643
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    hash = "sha256-me+fT79vwqBBNsRWWo58GdzBf58LNB4Mk+pmCLvn/ik=";
> +  };
> +
> +  sourceRoot = "${src.name}/auth";
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
