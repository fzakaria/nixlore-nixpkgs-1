From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmux: use finalAttrs pattern
Date: Mon, 31 Mar 2025 15:54:18 +0000
Message-ID: <394895.rc2021309721@nixpkgs.nixlore.dev>
In-Reply-To: <394895.patch.dcf592b94dfa@nixpkgs.nixlore.dev>
References: <394895@nixpkgs.nixlore.dev> <394895.patch.dcf592b94dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394895#discussion_r2021309721
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitmux/default.nix b/pkgs/applications/version-management/gitmux/default.nix
> @@ -3,30 +3,28 @@
> [...]
> +    rev = "v${finalAttrs.version}";
>      sha256 = "sha256-0Cw98hTg8qPu7BUTBDEgFBOpoCxstPW9HeNXQUUjgGA=";
>    };
>  
>    vendorHash = "sha256-PHY020MIuLlC1LqNGyBJRNd7J+SzoHbNMPAil7CKP/M=";
>  
>    nativeCheckInputs = [ git ];
> -  doCheck = true;

Why was it removed?
