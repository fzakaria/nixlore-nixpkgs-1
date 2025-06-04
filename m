From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rapidocr-onnxruntime: 1.4.4 -> 2.1.0
Date: Wed, 04 Jun 2025 03:44:20 +0000
Message-ID: <408208.rc2125526710@nixpkgs.nixlore.dev>
In-Reply-To: <408208.patch.f36ece2a4790@nixpkgs.nixlore.dev>
References: <408208@nixpkgs.nixlore.dev> <408208.patch.f36ece2a4790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408208#discussion_r2125526710
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -101,27 +101,16 @@ buildPythonPackage {
> [...]
> +  doCheck = false;
>  
>    meta = {
>      # This seems to be related to https://github.com/microsoft/onnxruntime/issues/10038
>      # Also some related issue: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2167713362
>      badPlatforms = [ "aarch64-linux" ];
> -    changelog = "https://github.com/RapidAI/RapidOCR/releases/tag/${src.tag}";
> +    changelog = "https://github.com/RapidAI/RapidOCR/releases/tag/${src.rev}";

```suggestion
    changelog = "https://github.com/RapidAI/RapidOCR/releases/tag/${src.tag}";
```
