From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysunspec2: init at 1.2.1
Date: Tue, 13 May 2025 18:53:13 +0000
Message-ID: <399797.rc2087444680@nixpkgs.nixlore.dev>
In-Reply-To: <399797.patch.bc797c58da46@nixpkgs.nixlore.dev>
References: <399797@nixpkgs.nixlore.dev> <399797.patch.bc797c58da46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399797#discussion_r2087444680
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysunspec2/default.nix b/pkgs/development/python-modules/pysunspec2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "sunspec2" ];
> +
> +  meta = with lib; {
> +    description = "Python library for interfacing with SunSpec devices.";

```suggestion
    description = "Python library for interfacing with SunSpec devices";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
