From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plover-stroke: init at 1.1.0
Date: Sat, 09 Nov 2024 19:57:56 +0000
Message-ID: <347511.rc1835509575@nixpkgs.nixlore.dev>
In-Reply-To: <347511.patch.39253c18ee6c@nixpkgs.nixlore.dev>
References: <347511@nixpkgs.nixlore.dev> <347511.patch.39253c18ee6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347511#discussion_r1835509575
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pythonImportsCheckHook
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Helper class for working with steno strokes";

```suggestion
    description = "Helper class for working with steno strokes";
    homepage = "https://github.com/openstenoproject/plover_stroke";
```
