From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Tue, 05 Nov 2024 23:16:37 +0000
Message-ID: <345554.rc1830198580@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.90b1a0b35395@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.90b1a0b35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1830198580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfatfs/default.nix b/pkgs/development/python-modules/pyfatfs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "pyfatfs";
> +    rev = "v${version}";
> +    hash = "sha256-26b4EV3WERUqJ10VkYov3PDFhSBcfxCF79P8Eg5xpoM=";
> +  };
> +
> +  doCheck = false;
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
