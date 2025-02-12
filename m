From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-gmessages: init at 0.6.0
Date: Wed, 12 Feb 2025 16:20:41 +0000
Message-ID: <381491.rc1952998282@nixpkgs.nixlore.dev>
In-Reply-To: <381491.patch.bfef815b6ec0@nixpkgs.nixlore.dev>
References: <381491@nixpkgs.nixlore.dev> <381491.patch.bfef815b6ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381491#discussion_r1952998282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = mautrix-gmessages; };
> +  };
> +
> +  meta = with lib; {
> +    description = "A Matrix-Google Messages puppeting bridge";

```suggestion
    description = "Matrix-Google Messages puppeting bridge";
```
