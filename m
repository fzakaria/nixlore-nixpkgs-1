From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gradio: 5.1.0 -> 5.11.0
Date: Tue, 07 Jan 2025 15:37:12 +0000
Message-ID: <371430.rc1905644121@nixpkgs.nixlore.dev>
In-Reply-To: <371430.patch.6bcb3566027e@nixpkgs.nixlore.dev>
References: <371430@nixpkgs.nixlore.dev> <371430.patch.6bcb3566027e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371430#discussion_r1905644121
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -185,6 +191,9 @@ buildPythonPackage rec {
>        "test_in_interface_as_output"
>        "test_should_warn_url_not_having_version"
>  
> +      # Numpy 2.x broke this test https://github.com/gradio-app/gradio/issues/10295
> +      "test_subclass_conversion"

```suggestion
```
Include https://github.com/gradio-app/gradio/commit/1e253ff127e97c18852a32cbc1269494c6cee017 in patches
