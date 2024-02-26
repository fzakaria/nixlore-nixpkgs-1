From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-unseal: init at 0.5.1
Date: Mon, 26 Feb 2024 19:15:58 +0000
Message-ID: <289855.rc1503170180@nixpkgs.nixlore.dev>
In-Reply-To: <289855.patch.dce1f4888be5@nixpkgs.nixlore.dev>
References: <289855@nixpkgs.nixlore.dev> <289855.patch.dce1f4888be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289855#discussion_r1503170180
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vault-unseal/package.nix b/pkgs/by-name/va/vault-unseal/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-vjU4080uCId/73F7CJKDtk9b1siCPIZOaSczKMNf0LE=";
> +  };
> +
> +  vendorHash = "sha256-SEA74Tk0R3BHyLMZEgKatfLGbX7l8Zyn/JkQVfEckI4=";
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    changelog = "https://github.com/lrstanley/vault-unseal/releases/tag/v${version}";
```
