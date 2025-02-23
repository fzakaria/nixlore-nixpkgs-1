From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tianshou: init at 1.1.0; sensai-utils: init at 1.4.0; rlcard: patch distutils; pettingzoo: fix dependencies
Date: Sun, 23 Feb 2025 15:00:11 +0000
Message-ID: <384526.rc1966805824@nixpkgs.nixlore.dev>
In-Reply-To: <384526.patch.f01bd0aca299@nixpkgs.nixlore.dev>
References: <384526@nixpkgs.nixlore.dev> <384526.patch.f01bd0aca299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384526#discussion_r1966805824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sensai-utils/default.nix b/pkgs/development/python-modules/sensai-utils/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [ typing-extensions ];
> +
> +  pythonImportsCheck = [ "sensai.util" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "Utilities from sensAI, the Python library for sensible AI ";

```suggestion
    description = "Utilities from sensAI, the Python library for sensible AI";
```
