From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitleaks: 8.20.1 -> 8.21.0
Date: Wed, 16 Oct 2024 14:02:38 +0000
Message-ID: <348923.rc1803175876@nixpkgs.nixlore.dev>
In-Reply-To: <348923.patch.96e708de7f9e@nixpkgs.nixlore.dev>
References: <348923@nixpkgs.nixlore.dev> <348923.patch.96e708de7f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348923#discussion_r1803175876
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitleaks/default.nix b/pkgs/tools/security/gitleaks/default.nix
> @@ -44,6 +45,8 @@ buildGoModule rec {
>      command = "${pname} version";
>    };
>  
> +  passthru.updateScript = nix-update-script { };

Bot and `nix-update` worked fine in the past. Does adding `nix-update-script` solve an issue or is it just for convenience?
