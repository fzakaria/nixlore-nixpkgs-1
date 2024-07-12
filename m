From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brainflow: init at 5.12.1
Date: Fri, 12 Jul 2024 12:24:16 +0000
Message-ID: <324462.rc1675770443@nixpkgs.nixlore.dev>
In-Reply-To: <324462.rc1667636314@nixpkgs.nixlore.dev>
References: <324462@nixpkgs.nixlore.dev> <324462.rc1667636314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324462#discussion_r1675770443
X-GitHub-Login: JohnRTitor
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

PING @Pandapip1
