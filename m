From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termshot: init at 0.2.7
Date: Thu, 09 Nov 2023 09:22:15 +0000
Message-ID: <266431.rc1387711450@nixpkgs.nixlore.dev>
In-Reply-To: <266431.patch.a580d5ab33d8@nixpkgs.nixlore.dev>
References: <266431@nixpkgs.nixlore.dev> <266431.patch.a580d5ab33d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266431#discussion_r1387711450
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termshot/package.nix b/pkgs/by-name/te/termshot/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "termshot";
> +  version = "0.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "homeport";
> +    repo = pname;

```suggestion
    repo = "termshot";
```
