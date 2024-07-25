From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 5.3.4 -> 5.4.1
Date: Thu, 25 Jul 2024 10:19:14 +0000
Message-ID: <329842.rc1691210597@nixpkgs.nixlore.dev>
In-Reply-To: <329842.patch.4baaec994f63@nixpkgs.nixlore.dev>
References: <329842@nixpkgs.nixlore.dev> <329842.patch.4baaec994f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329842#discussion_r1691210597
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "5.4.1";
>  
>    src = fetchFromGitHub {
>      owner = "tesseract-ocr";
>      repo = "tesseract";
>      rev = version;
> -    sha256 = "sha256-IKxzDhSM+BPsKyQP3mADAkpRSGHs4OmdFIA+Txt084M=";
> +    sha256 = "sha256-Yce9DVt1RJZkwN7ZlUE57eHm+cB9z7MbdFv8uCiGapo=";

```suggestion
    hash = "sha256-Yce9DVt1RJZkwN7ZlUE57eHm+cB9z7MbdFv8uCiGapo=";
```
