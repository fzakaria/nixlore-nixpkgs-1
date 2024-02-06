From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-directory-connector: init GUI at 2023.10.0
Date: Tue, 06 Feb 2024 17:11:24 +0000
Message-ID: <284623.rc1480275835@nixpkgs.nixlore.dev>
In-Reply-To: <284623.rc1478057304@nixpkgs.nixlore.dev>
References: <284623@nixpkgs.nixlore.dev> <284623.rc1478057304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284623#discussion_r1480275835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +      pkg-config
> +    ];
> +
> +    meta = with lib; {
> +      description = "LDAP connector for Bitwarden";
> +      homepage = "https://github.com/bitwarden/directory-connector";
> +      license = licenses.gpl3Only;
> +      maintainers = with maintainers; [Silver-Golden];

if you want to 

```suggestion
      maintainers = with maintainers; [ Silver-Golden SuperSandro2000 ];
```
