From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Thu, 01 May 2025 19:57:11 +0000
Message-ID: <403417.rc2070728195@nixpkgs.nixlore.dev>
In-Reply-To: <403417.patch.7a550016fe7a@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev> <403417.patch.7a550016fe7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#discussion_r2070728195
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/korrect/package.nix b/pkgs/by-name/ko/korrect/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-LS3pzDIb1G6lrP8lAG/Yd7Zcehjm5/TNEvTI+MnOomk=";
> +  };
> +  cargoHash = "sha256-vpjldD+aVVgCMQ/n+WZDPMMBRFPEeQZa09b45Q3m5UM=";
> +
> +  # TODO updatescript
> +  meta = {
> +    description = "A kubectl version managing shim that invokes the correct kubectl version ☸ ";

Please avoid articles at the beginning of description and symbols :)

```suggestion
    description = "Kubectl version managing shim that invokes the correct kubectl version";
```
