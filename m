From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termshot: init at 0.2.7
Date: Thu, 09 Nov 2023 09:21:57 +0000
Message-ID: <266431.rc1387711071@nixpkgs.nixlore.dev>
In-Reply-To: <266431.patch.a580d5ab33d8@nixpkgs.nixlore.dev>
References: <266431@nixpkgs.nixlore.dev> <266431.patch.a580d5ab33d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266431#discussion_r1387711071
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termshot/package.nix b/pkgs/by-name/te/termshot/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "termshot";
> +  version = "0.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "homeport";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Sxp6abYq0MrqtqDdpffSBdZB3/EyIMF9Ixsc7IgW5hI=";

```suggestion
    hash = "sha256-Sxp6abYq0MrqtqDdpffSBdZB3/EyIMF9Ixsc7IgW5hI=";
```
