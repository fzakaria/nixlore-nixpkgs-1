From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kardolus-chatgpt-cli: init at 1.8.4
Date: Fri, 27 Jun 2025 14:22:52 +0000
Message-ID: <418977.rc2172159561@nixpkgs.nixlore.dev>
In-Reply-To: <418977.patch.48742217e289@nixpkgs.nixlore.dev>
References: <418977@nixpkgs.nixlore.dev> <418977.patch.48742217e289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418977#discussion_r2172159561
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix b/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-vr61SrIYun6KUB9u+ZtUmdGO/ks2aQnAMAQ0g6QPaho=";
> +  };
> +
> +  vendorHash = null;
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  postInstall = ''

```suggestion
  postFixup = ''
```
