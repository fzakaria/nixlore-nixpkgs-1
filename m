From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smassh: init at 3.1.3
Date: Tue, 09 Apr 2024 06:23:39 +0000
Message-ID: <302618.rc1556990132@nixpkgs.nixlore.dev>
In-Reply-To: <302618.patch.5dccc92115d4@nixpkgs.nixlore.dev>
References: <302618@nixpkgs.nixlore.dev> <302618.patch.5dccc92115d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302618#discussion_r1556990132
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smassh/package.nix b/pkgs/by-name/sm/smassh/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = smassh;
> +    command = "HOME=$(mktemp -d) smassh --version";
> +  };
> +
> +  meta = with lib; {
> +    description = "a TUI based typing test application inspired by MonkeyType";

```suggestion
    description = "A TUI based typing test application inspired by MonkeyType";
```
