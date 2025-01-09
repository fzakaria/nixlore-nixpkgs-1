From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Thu, 09 Jan 2025 11:29:02 +0000
Message-ID: <371449.rc1908612615@nixpkgs.nixlore.dev>
In-Reply-To: <371449.patch.81af87439337@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.patch.81af87439337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1908612615
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1677,6 +1677,8 @@ self: super: with self; {
>  
>    biopython = callPackage ../development/python-modules/biopython { };
>  
> +  biosppy = calPackage ../development/python-modules/biosppy { };

```suggestion
  biosppy = callPackage ../development/python-modules/biosppy { };
```
