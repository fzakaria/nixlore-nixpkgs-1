From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitleaks: 8.20.1 -> 8.21.0
Date: Fri, 18 Oct 2024 20:29:40 +0000
Message-ID: <348923.rc1806988277@nixpkgs.nixlore.dev>
In-Reply-To: <348923.rc1803175876@nixpkgs.nixlore.dev>
References: <348923@nixpkgs.nixlore.dev> <348923.rc1803175876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348923#discussion_r1806988277
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitleaks/default.nix b/pkgs/tools/security/gitleaks/default.nix
> @@ -44,6 +45,8 @@ buildGoModule rec {
>      command = "${pname} version";
>    };
>  
> +  passthru.updateScript = nix-update-script { };

I'm fine with this line being here purely for convenience. I encourage you to open a PR updating the `pkgs/README.md` documentation if you'd like to steer people towards `nix-update`.
