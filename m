From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sun, 22 Jun 2025 12:33:22 +0000
Message-ID: <415364.rc2160332208@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2147809013@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2147809013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2160332208
X-GitHub-Login: Anderssorby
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

Yes, it was broken
