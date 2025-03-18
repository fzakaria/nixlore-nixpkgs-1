From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Tue, 18 Mar 2025 07:50:22 +0000
Message-ID: <356174.rc2000402762@nixpkgs.nixlore.dev>
In-Reply-To: <356174.rc1996691314@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.rc1996691314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r2000402762
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  dependencies = [
> +    pyyaml
> +    jsonschema
> +    typing-extensions
> +    importlib-resources
> +    packaging
> +    referencing

Thanks!
