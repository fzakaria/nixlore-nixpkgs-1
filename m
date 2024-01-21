From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: unstable-2023-01-29 -> 0.10.2
Date: Sun, 21 Jan 2024 04:11:50 +0000
Message-ID: <282467.rc1460714213@nixpkgs.nixlore.dev>
In-Reply-To: <282467.patch.108dfbc2c4a8@nixpkgs.nixlore.dev>
References: <282467@nixpkgs.nixlore.dev> <282467.patch.108dfbc2c4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282467#discussion_r1460714213
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcbor/default.nix b/pkgs/development/libraries/libcbor/default.nix
> @@ -14,13 +14,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "PJK";
>      repo = "libcbor";
> -    rev = "cb4162f40d94751141b4d43b07c4add83e738a68";
> -    sha256 = "sha256-ZTa+wG1g9KsVoqJG/yqxo2fJ7OhPnaI9QcfOmpOT3pg=";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-eE11hYPsOKqfoX8fx/oYfOAichhUe4mMpNQNVZ6vAUI=";

```suggestion
    hash = "sha256-eE11hYPsOKqfoX8fx/oYfOAichhUe4mMpNQNVZ6vAUI=";
```
for SRI hash notations `hash` attribute is preferred
