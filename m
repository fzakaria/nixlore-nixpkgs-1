From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 64tass: init at 1.60.3243
Date: Fri, 08 Aug 2025 19:02:55 +0000
Message-ID: <425210.rc2263801029@nixpkgs.nixlore.dev>
In-Reply-To: <425210.patch.2e5f32fc6326@nixpkgs.nixlore.dev>
References: <425210@nixpkgs.nixlore.dev> <425210.patch.2e5f32fc6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425210#discussion_r2263801029
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/64/64tass/package.nix b/pkgs/by-name/64/64tass/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-73/MoQqqM966xtN4D8F85HZSw/gEpcFQ2JiH3k6vI+4=";
> +  };
> +
> +  installFlags = [ "prefix=$(out)" ];
> +
> +  meta = {
> +    homepage = "https://tass64.sourceforge.net/";
> +    description = "multi pass optimizing macro assembler for the 65xx series of processors";

```suggestion
    description = "Multi pass optimizing macro assembler for the 65xx series of processors";
```
Be capitalized.
