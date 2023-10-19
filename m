From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexdino: 0.1.2 -> 0.1.3
Date: Thu, 19 Oct 2023 01:01:05 +0000
Message-ID: <261910.rc1364752283@nixpkgs.nixlore.dev>
In-Reply-To: <261910.patch.760354bf972f@nixpkgs.nixlore.dev>
References: <261910@nixpkgs.nixlore.dev> <261910.patch.760354bf972f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261910#discussion_r1364752283
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/hexdino/default.nix b/pkgs/applications/editors/hexdino/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-OFtOa6StpOuLgkULnY5MlqDcSTEiMxogowHIBEiGr4E=";
> +    sha256 = "sha256-glbyftCJiP0/5trW7DOcVCU2q4ZH3zFK96eyGuYR8eY=";
>    };
>  
> -  cargoSha256 = "sha256-lvLiRQNH3rpu+JTXWhQtXczmGRWGtnnLDknZaMp3d0s=";
> +  cargoSha256 = "sha256-nldA8gDMj0iO+HgatiuMqzR6ZCjbxFsTp5pDGbFKA1k=";

```suggestion
  cargoHash = "sha256-nldA8gDMj0iO+HgatiuMqzR6ZCjbxFsTp5pDGbFKA1k=";
```
