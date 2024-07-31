From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghidra-extensions.ret-sync: init at unstable-2024-05-29
Date: Wed, 31 Jul 2024 23:37:06 +0000
Message-ID: <315672.rc1699213832@nixpkgs.nixlore.dev>
In-Reply-To: <315672.patch.57a7c134de90@nixpkgs.nixlore.dev>
References: <315672@nixpkgs.nixlore.dev> <315672.patch.57a7c134de90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315672#discussion_r1699213832
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
> @@ -1,14 +1,26 @@
> [...]
>  
>    ghidraninja-ghidra-scripts = self.callPackage ./extensions/ghidraninja-ghidra-scripts { };
>  
>    gnudisassembler = self.callPackage ./extensions/gnudisassembler { inherit ghidra; };
>  
>    machinelearning = self.callPackage ./extensions/machinelearning { inherit ghidra; };
>  
> +  lightkeeper = self.callPackage ./extensions/lightkeeper { };

Reorder before `machinelearning` to keep it alphabetical
