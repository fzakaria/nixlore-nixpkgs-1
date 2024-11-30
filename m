From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.vobject: 0.9.7 -> 0.9.8
Date: Sat, 30 Nov 2024 02:31:49 +0000
Message-ID: <353145.rc1864050226@nixpkgs.nixlore.dev>
In-Reply-To: <353145.patch.21d6e5c77685@nixpkgs.nixlore.dev>
References: <353145@nixpkgs.nixlore.dev> <353145.patch.21d6e5c77685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353145#discussion_r1864050226
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vobject/default.nix b/pkgs/development/python-modules/vobject/default.nix
> @@ -3,29 +3,42 @@
> [...]
> +  pythonImportsCheck = [ "vobject" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pytestFlagsArray = [ "tests.py" ];
>  
>    meta = with lib; {
>      description = "Module for reading vCard and vCalendar files";

```suggestion
  meta = with lib; {
    changelog = "https://github.com/py-vobject/vobject/releases/tag/v${version}";
    description = "Module for reading vCard and vCalendar files";
```
