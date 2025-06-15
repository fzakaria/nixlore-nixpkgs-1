From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sun, 15 Jun 2025 12:33:36 +0000
Message-ID: <415364.rc2147809013@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2147809013
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pennylane" ];
> +
> +  pythonRemoveDeps = [
> +    "pennylane-lightning"

Why is this removed? You've packaged this?
