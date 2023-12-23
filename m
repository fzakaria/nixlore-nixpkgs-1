From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 16:49:51 +0000
Message-ID: <276158.rc1435650539@nixpkgs.nixlore.dev>
In-Reply-To: <276158.patch.33b740ff552c@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev> <276158.patch.33b740ff552c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#discussion_r1435650539
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pushup/package.nix b/pkgs/by-name/pu/pushup/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "A web framework for Go";
> +    homepage = "https://pushup.adhoc.dev/";
> +    license = licenses.mit;
> +    changelog = "https://github.com/adhocteam/${pname}/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/adhocteam/pushup/blob/${src.rev}/CHANGELOG.md";
```
