From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Tue, 06 Aug 2024 13:56:20 +0000
Message-ID: <329102.rc1705589656@nixpkgs.nixlore.dev>
In-Reply-To: <329102.rc1705384322@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev> <329102.rc1705384322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1705589656
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "KarypisLab";
> +    repo = "ParMETIS";
> +    rev = "d90a2a6cf08d1d35422e060daa28718376213659";
> +    hash = "sha256-22YQxwC0phdMLX660wokRgmAif/9tRbUmQWwNMZ//7M=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  enableParallelBuilding = true;

I think you mentioned this before: 
![image](https://github.com/user-attachments/assets/5a1b8c5e-ef3e-4ebe-baae-6950f54b3509)

https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1689175243

Or am i using this incorrectly? I just added it to the nativeBuildInputs
