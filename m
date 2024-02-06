From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: init at 0.11.0
Date: Tue, 06 Feb 2024 11:35:37 +0000
Message-ID: <286147.rc1479631990@nixpkgs.nixlore.dev>
In-Reply-To: <286147.patch.507aa326d57a@nixpkgs.nixlore.dev>
References: <286147@nixpkgs.nixlore.dev> <286147.patch.507aa326d57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286147#discussion_r1479631990
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Real-time, eBPF-based Security Observability and Runtime Enforcement tool";
> +    homepage = "https://github.com/cilium/tetragon";
> +    license = {
> +      url = "https://github.com/cilium/tetragon/blob/main/LICENSE";
> +    };

How about using the existing licence? https://github.com/NixOS/nixpkgs/blob/919cb864b1d7a4bee3d88c801f71daede4be5aec/lib/licenses.nix#L127
