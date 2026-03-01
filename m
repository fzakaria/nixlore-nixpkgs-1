From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netboxPlugins.netbox-branching: init at 1.2.1
Date: Sun, 01 Mar 2026 22:51:22 +0000
Message-ID: <382309.rc2869929260@nixpkgs.nixlore.dev>
In-Reply-To: <382309@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309#discussion_r2869929260
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -1144,6 +1144,12 @@ lib.mapAttrs mkLicense (
> [...]
>      };
>  
> +    polyFormShield = {
> +      fullName = "PolyForm Shield License 1.0.0";
> +      url = "https://polyformproject.org/wp-content/uploads/2020/06/PolyForm-Shield-1.0.0.txt";
> +      free = false;
> +    };
> +

I have another package that has the same license, and after talking in the matrix about it, i believe we should set redistributable = true;.
Can you also fix the typo in the commit title (`liceses:` -> `licenses:`)
