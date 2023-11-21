From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 10:56:26 +0000
Message-ID: <268746.rc1400398233@nixpkgs.nixlore.dev>
In-Reply-To: <268746.rc1399839916@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.rc1399839916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1400398233
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14126,7 +14122,6 @@ self: super: with self; {
>    };
>  
>    torchWithCuda = self.torch.override {
> -    magma = pkgs.magma-cuda-static;

Marking resolved as per https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1400351241
