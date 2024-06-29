From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convmv: add Darwin support, reformat & migrate to pkgs/by-name
Date: Sat, 29 Jun 2024 03:09:35 +0000
Message-ID: <321858.rc1659500203@nixpkgs.nixlore.dev>
In-Reply-To: <321858.patch.d44cc3b61686@nixpkgs.nixlore.dev>
References: <321858@nixpkgs.nixlore.dev> <321858.patch.d44cc3b61686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321858#discussion_r1659500203
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convmv/package.nix b/pkgs/by-name/co/convmv/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    '';
> +
> +  dontPatchShebangs = true;
> +
> +  meta = with lib; {
> +    description = "Converts filenames from one encoding to another";
> +    downloadPage = "https://www.j3e.de/linux/convmv/";
> +    license = with licenses; [ gpl2Only gpl3Only ];

ℹ️ WhenI run `nix run github:NixOS/nixfmt pkgs/by-name/co/convmv/package.nix` the following change is made:
```suggestion
    license = with licenses; [
      gpl2Only
      gpl3Only
    ];
```
