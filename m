From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add autoRemoveOnStop option
Date: Tue, 04 Mar 2025 22:37:40 +0000
Message-ID: <387051.rc1980345054@nixpkgs.nixlore.dev>
In-Reply-To: <387051.patch.542a053b32f3@nixpkgs.nixlore.dev>
References: <387051@nixpkgs.nixlore.dev> <387051.patch.542a053b32f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387051#discussion_r1980345054
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -381,6 +381,14 @@ let
>            '';
>          };
>  
> +        autoRemoveOnStop = mkOption {
> +          type = with types; bool;

```suggestion
          type = types.bool;
```
