From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brainflow: init at 5.12.1
Date: Fri, 12 Jul 2024 17:59:29 +0000
Message-ID: <324462.rc1676294798@nixpkgs.nixlore.dev>
In-Reply-To: <324462.rc1667636314@nixpkgs.nixlore.dev>
References: <324462@nixpkgs.nixlore.dev> <324462.rc1667636314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324462#discussion_r1676294798
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brainflow/default.nix b/pkgs/development/python-modules/brainflow/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    mkdir -p "$out/${python.sitePackages}/brainflow/lib/"
> +    cp -Tr "${brainflow}/lib" "$out/${python.sitePackages}/brainflow/lib/"
> +  '';
> +
> +  pythonImportsCheck = [ "brainflow" ];
> +
> +  meta = {
> +    description = "BrainFlow is a library intended to obtain, parse and analyze EEG, EMG, ECG and other kinds of data from biosensors.";

Resolved by inheriting meta from the brainflow C library.
