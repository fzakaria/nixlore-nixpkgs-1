From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.certbot-dns-linode: init at 2.11.0
Date: Thu, 19 Dec 2024 14:01:51 +0000
Message-ID: <331147.rc1892198415@nixpkgs.nixlore.dev>
In-Reply-To: <331147.patch.4c0822f195bf@nixpkgs.nixlore.dev>
References: <331147@nixpkgs.nixlore.dev> <331147.patch.4c0822f195bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331147#discussion_r1892198415
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot-dns-linode/default.nix b/pkgs/development/python-modules/certbot-dns-linode/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  sourceRoot = "${src.name}/certbot-dns-linode";
> +
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
