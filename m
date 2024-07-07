From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brainflow: init at 5.12.1
Date: Sun, 07 Jul 2024 08:19:28 +0000
Message-ID: <324462.rc1667636314@nixpkgs.nixlore.dev>
In-Reply-To: <324462.patch.78936724cd8a@nixpkgs.nixlore.dev>
References: <324462@nixpkgs.nixlore.dev> <324462.patch.78936724cd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324462#discussion_r1667636314
X-GitHub-Login: kirillrdy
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

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

should not mention package name and end with period.
