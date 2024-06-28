From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-cmdb: init at 1.31, python3Packages.jsonxs: init at 0.6
Date: Fri, 28 Jun 2024 18:36:05 +0000
Message-ID: <317405.rc1659165581@nixpkgs.nixlore.dev>
In-Reply-To: <317405.patch.909af8cf75be@nixpkgs.nixlore.dev>
References: <317405@nixpkgs.nixlore.dev> <317405.patch.909af8cf75be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317405#discussion_r1659165581
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansible-cmdb/package.nix b/pkgs/by-name/an/ansible-cmdb/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +, fetchFromGitHub
> +, substituteAll
> +, python3
> +, testers
> +, ansible-cmdb
> +}:
> +let
> +  inherit (python3.pkgs)

```suggestion
  inherit (python3Packages)
```
