From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: 1.5.0 -> 1.7.1
Date: Sat, 24 Feb 2024 17:32:23 +0000
Message-ID: <291177.rc1501650603@nixpkgs.nixlore.dev>
In-Reply-To: <291177.patch.40be4427ba62@nixpkgs.nixlore.dev>
References: <291177@nixpkgs.nixlore.dev> <291177.patch.40be4427ba62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291177#discussion_r1501650603
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/opentoonz/source.nix b/pkgs/applications/graphics/opentoonz/source.nix
> @@ -1,16 +1,16 @@
> [...]
>    };
>  
>    src = fetchFromGitHub {
>      owner = "opentoonz";
>      repo = "opentoonz";
>      rev = "v${versions.opentoonz}";
> -    sha256 = "1rw30ksw3zjph1cwxkfvqj0330v8wd4333gn0fdf3cln1w0549lk";
> +    sha256 = "sha256-5iXOvh4QTv+G0fjEHU62u7QCee+jbvKhK0+fQXbdJis=";

```suggestion
    hash = "sha256-5iXOvh4QTv+G0fjEHU62u7QCee+jbvKhK0+fQXbdJis=";
```
