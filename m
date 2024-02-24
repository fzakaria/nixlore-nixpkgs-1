From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch2pr: init at 0.22.0
Date: Sat, 24 Feb 2024 10:41:32 +0000
Message-ID: <291104.rc1501396661@nixpkgs.nixlore.dev>
In-Reply-To: <291104.patch.13fbea497021@nixpkgs.nixlore.dev>
References: <291104@nixpkgs.nixlore.dev> <291104.patch.13fbea497021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291104#discussion_r1501396661
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patch2pr/package.nix b/pkgs/by-name/pa/patch2pr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      command = "patch2pr --help";
> +      version = "patch2pr";
> +    };
> +
> +  meta = {
> +    description = "Create pull requests from patches without cloning the repository";
> +    homepage = "https://github.com/bluekeyes/patch2pr";
> +    changelog = "https://github.com/bluekeyes/patch2pr/releases/tag/v${self.version}";

```suggestion
    changelog = "https://github.com/bluekeyes/patch2pr/releases/tag/v${src.rev}";
```
