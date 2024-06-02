From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Sun, 02 Jun 2024 11:51:07 +0000
Message-ID: <316647.rc1623393620@nixpkgs.nixlore.dev>
In-Reply-To: <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1623393620
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      repo = pname;
> +      rev = version;
> +      hash = "sha256-Q3MHa7nCeF31n7JPltcemFBc/sJwGA9Ev0ymjQhY/U0=";
> +    };
> +
> +    patches = [
> +      ./enforce-plugin-versions.patch
> +      ./platform-independent-only.patch

```suggestion
      # <explain why this patch is needed>
      ./enforce-plugin-versions.patch
      # <explain why this patch is needed>
      ./platform-independent-only.patch
```
