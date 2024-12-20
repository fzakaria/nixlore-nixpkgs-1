From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpi-agent: init at 1.11
Date: Fri, 20 Dec 2024 09:06:42 +0000
Message-ID: <361746.rc1893665977@nixpkgs.nixlore.dev>
In-Reply-To: <361746.rc1893629518@nixpkgs.nixlore.dev>
References: <361746@nixpkgs.nixlore.dev> <361746.rc1893629518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361746#discussion_r1893665977
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glpi-agent/package.nix b/pkgs/by-name/gl/glpi-agent/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +          ]
> +        }
> +      fi
> +    done
> +  '';
> +
> +  outputs = [ "out" ];
> +

Yes
