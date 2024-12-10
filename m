From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Tue, 10 Dec 2024 15:31:05 +0000
Message-ID: <363626.rc1878320207@nixpkgs.nixlore.dev>
In-Reply-To: <363626.rc1878294944@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.rc1878294944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1878320207
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/package.nix b/pkgs/by-name/mu/multipass/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    description = "Ubuntu VMs on demand for any workstation";
> +    inherit (commonMeta)
> +      homepage
> +      license
> +      maintainers
> +      platforms
> +      ;
> +  };

Hah, I just changed that back following the last review - which way around should I prefer :)
