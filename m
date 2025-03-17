From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Mon, 17 Mar 2025 15:55:05 +0000
Message-ID: <356174.rc1999084195@nixpkgs.nixlore.dev>
In-Reply-To: <356174.rc1996691314@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.rc1996691314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r1999084195
X-GitHub-Login: Lykos153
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

they should be sorted correctly [now](https://github.com/NixOS/nixpkgs/compare/e88538c2aa8dd81504833bbbeb277479ecc629b0..626497088ac878abab32014561b73004eb3acf04)
